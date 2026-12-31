"""Runs the TRO env logger (a Windows program, under wine) for the `.tro` command."""
import io
import os
import pathlib
import re
import shutil
import signal
import subprocess
import tempfile
import zipfile

TRO_EXE = os.environ.get("TRO_EXE", "/opt/tro/tro.exe")
WINE = os.environ.get("TRO_WINE") or shutil.which("wine") or "/usr/lib/wine/wine64"
WINEPREFIX = os.environ.get("WINEPREFIX", "/opt/wine")

LOG_TIMEOUT = 150      # seconds of real time before the whole run is killed
FETCH_TIMEOUT = 90     # the logger's own limit for `fetch`
MEMORY_MB = 384        # script memory
PROCESS_MB = 600       # whole logger, log included
MAX_FILE = 8 * 1024 * 1024


# settings changed with `.trocfg`: name -> (default, lowest, highest) for numbers
NUMBERS = {
    "timeout": (LOG_TIMEOUT, 30, 600),      # real seconds for a whole `.tro` run
    "script": (30, 5, 180),                 # seconds of work the script itself may use
    "fetch": (FETCH_TIMEOUT, 30, 300),      # seconds for `.tro fetch`
    "memory": (MEMORY_MB, 64, 384),         # script memory, MB (the server has about 950)
}
SWITCHES = {"internet": True, "clean": True, "suppose": True}
DEFAULT_EXECUTOR = "Potassium"
DEFAULTS = {**{k: v[0] for k, v in NUMBERS.items()}, **SWITCHES, "executor": DEFAULT_EXECUTOR}


def parse_setting(name: str, value: str):
    """The value to store for `.trocfg name value`. Raises ValueError with a message for the user."""
    if name in NUMBERS:
        _, low, high = NUMBERS[name]
        if not value.isdecimal() or not low <= int(value) <= high:
            raise ValueError(f"`{name}` لازم رقم من {low} إلى {high}")
        return int(value)
    if name in SWITCHES:
        if value.lower() not in ("on", "off"):
            raise ValueError(f"`{name}` لازم `on` أو `off`")
        return value.lower() == "on"
    if name == "executor":
        if not re.fullmatch(r"[A-Za-z0-9 _.-]{1,30}", value) or value.startswith("-"):
            raise ValueError("اسم المنفذ: حروف إنجليزية وأرقام، لين 30 حرف")
        return value
    raise ValueError("إعداد غير معروف. اكتب `.trocfg` تشوف القائمة")


def settings(saved) -> dict:
    """Defaults plus whatever in the saved file is still valid."""
    result = dict(DEFAULTS)
    for name, value in (saved.items() if isinstance(saved, dict) else ()):
        try:
            text = ("on" if value else "off") if isinstance(value, bool) else str(value)
            result[name] = parse_setting(name, text)
        except ValueError:
            pass
    return result


def available() -> bool:
    return os.path.isfile(TRO_EXE) and os.path.isfile(WINE)


def _env() -> dict:
    # a clean environment: the scripts being logged must never be able to reach the bot's secrets
    return {
        "PATH": os.environ.get("PATH", "/usr/bin:/bin"),
        "HOME": os.environ.get("HOME", "/root"),
        "WINEPREFIX": WINEPREFIX,
        "WINEDEBUG": "-all",
        "LANG": "C.UTF-8",
    }


def _run(args: list, cwd: str, timeout: int) -> tuple[int | None, str]:
    """Exit code (None on timeout) and the end of what the logger said."""
    with open(os.path.join(cwd, ".stdout"), "wb") as out:
        proc = subprocess.Popen([WINE, TRO_EXE, *args], cwd=cwd, env=_env(), stdin=subprocess.DEVNULL,
                                stdout=out, stderr=subprocess.STDOUT, start_new_session=True)
        try:
            code = proc.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            try:
                os.killpg(proc.pid, signal.SIGKILL)
            except OSError:
                pass
            proc.wait(timeout=10)
            code = None
    with open(os.path.join(cwd, ".stdout"), "rb") as f:
        f.seek(max(0, os.path.getsize(f.name) - 1500))
        return code, f.read().decode("utf-8", "replace")


def _fit(data: bytes) -> bytes:
    if len(data) <= MAX_FILE:
        return data
    return data[:MAX_FILE] + b"\n... (cut: too large for Discord)\n"


def run_log(source: bytes, cfg: dict | None = None) -> tuple[bool, str, dict]:
    """Log everything a script does. Returns (ok, message, {file name: bytes})."""
    with tempfile.TemporaryDirectory(prefix="tro_") as work:
        pathlib.Path(work, "script.luau").write_bytes(source)
        cfg = cfg or DEFAULTS
        args = ["--memory-mb", str(cfg["memory"]), "--process-mb", str(PROCESS_MB),
                "--timeout", str(cfg["script"]), "--executor", cfg["executor"], "--log", "log.txt"]
        if cfg["internet"]:
            args.append("--internet")
        if cfg["clean"]:
            args += ["--reconstruct", "clean.luau"]
        if not cfg["suppose"]:
            args.append("--no-suppose")
        code, tail = _run([*args, "script.luau"], work, cfg["timeout"])
        files = {}
        for name, shown in (("log.txt", "tro_log.txt"), ("clean.luau", "tro_clean.luau")):
            path = pathlib.Path(work, name)
            if path.is_file() and path.stat().st_size:
                with path.open("rb") as f:
                    files[shown] = _fit(f.read(MAX_FILE + 1))
    if code is None:
        return bool(files), "انتهى الوقت", files
    return bool(files), "" if files else tail.strip()[-300:], files


def run_fetch(target: str, key: str = "", cfg: dict | None = None) -> tuple[bool, str, dict]:
    """Keep every file a loadstring (or its address) downloads and runs, as one zip."""
    limit = (cfg or DEFAULTS)["fetch"]
    with tempfile.TemporaryDirectory(prefix="tro_") as work:
        if re.fullmatch(r"https?://\S+", target):
            args = ["fetch", "--out", "out", "--timeout", str(limit)]
            if key:
                args += ["--key", key]
            args.append(target)
        else:
            # always handed over as a file: never as an option or a path of this server
            pathlib.Path(work, "snippet.lua").write_text(target, encoding="utf-8")
            args = ["fetch", "--out", "out", "--timeout", str(limit), "snippet.lua"]
        code, tail = _run(args, work, limit + 45)
        out = pathlib.Path(work, "out")
        found = sorted(p for p in out.rglob("*") if p.is_file()) if out.is_dir() else []
        buffer, total, skipped = io.BytesIO(), 0, 0
        with zipfile.ZipFile(buffer, "w", zipfile.ZIP_DEFLATED) as bundle:
            for path in found:
                size = path.stat().st_size
                if total + size > 4 * MAX_FILE:
                    skipped += 1
                    continue
                total += size
                bundle.write(path, path.relative_to(out).as_posix())
    if not found:
        return False, "انتهى الوقت" if code is None else tail.strip()[-300:], {}
    data = buffer.getvalue()
    if len(data) > MAX_FILE:
        return False, "النتيجة أكبر من حد ديسكورد", {}
    main = re.search(r"(?m)^(Main script:.*|failed:.*|the player was kicked.*)$", tail)
    note = main.group(1)[:200] if main else ""
    if skipped:
        note += f" (تم تخطي {skipped} ملف كبير)"
    return True, note, {"tro_fetch.zip": data}
