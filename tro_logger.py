"""Runs the env loggers: TRO (a Windows program, under wine) for `.tro`, and the Linux build for `.tro_test`."""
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
TEST_EXE = os.environ.get("TRO_TEST_EXE", "/opt/tro/tro_test")

# always the strongest settings this server can carry (about 950 MB, shared with the bot)
LOG_TIMEOUT = 720      # seconds of real time before the whole run is killed
SCRIPT_TIMEOUT = 180   # seconds of work the script itself may use
SUPPOSE_RUNS = 100     # re-runs that make up what the script's game would hold
SUPPOSE_SECONDS = 120  # real time for those re-runs together
FETCH_TIMEOUT = 300    # the logger's own limit for `fetch`
MEMORY_MB = 384        # script memory
PROCESS_MB = 600       # whole logger, log included
MAX_FILE = 8 * 1024 * 1024


def available(test: bool = False) -> bool:
    if test:
        return os.path.isfile(TEST_EXE)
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


def _run(args: list, cwd: str, timeout: int, test: bool = False) -> tuple[int | None, str]:
    """Exit code (None on timeout) and the end of what the logger said."""
    with open(os.path.join(cwd, ".stdout"), "wb") as out:
        proc = subprocess.Popen([TEST_EXE, *args] if test else [WINE, TRO_EXE, *args], cwd=cwd, env=_env(), stdin=subprocess.DEVNULL,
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


def run_log(source: bytes, test: bool = False) -> tuple[bool, str, dict]:
    """Log everything a script does. Returns (ok, message, {file name: bytes})."""
    with tempfile.TemporaryDirectory(prefix="tro_") as work:
        pathlib.Path(work, "script.luau").write_bytes(source)
        # the newer build can also log the script's own operations and keep cut texts whole
        extra = ["--hookop", "--texts", "texts.txt"] if test else []
        code, tail = _run([*extra, "--internet", "--memory-mb", str(MEMORY_MB), "--process-mb", str(PROCESS_MB),
                           "--timeout", str(SCRIPT_TIMEOUT), "--suppose-runs", str(SUPPOSE_RUNS),
                           "--suppose-seconds", str(SUPPOSE_SECONDS),
                           "--log", "log.txt", "--reconstruct", "clean.luau", "script.luau"], work, LOG_TIMEOUT, test)
        files = {}
        prefix = "tro_test" if test else "tro"
        for name, shown in (("log.txt", "log.txt"), ("clean.luau", "clean.luau"), ("texts.txt", "texts.txt")):
            path = pathlib.Path(work, name)
            if path.is_file() and path.stat().st_size:
                with path.open("rb") as f:
                    files[f"{prefix}_{shown}"] = _fit(f.read(MAX_FILE + 1))
    if sum(map(len, files.values())) > MAX_FILE:   # Discord limits the whole message, not each file
        buffer = io.BytesIO()
        with zipfile.ZipFile(buffer, "w", zipfile.ZIP_DEFLATED) as bundle:
            for name, data in files.items():
                bundle.writestr(name, data)
        if len(buffer.getvalue()) <= MAX_FILE:
            files = {f"{prefix}_result.zip": buffer.getvalue()}
        else:
            files.pop(f"{prefix}_texts.txt", None)
    if code is None:
        return bool(files), "انتهى الوقت", files
    return bool(files), "" if files else tail.strip()[-300:], files


def run_fetch(target: str, key: str = "", test: bool = False) -> tuple[bool, str, dict]:
    """Keep every file a loadstring (or its address) downloads and runs, as one zip."""
    with tempfile.TemporaryDirectory(prefix="tro_") as work:
        if re.fullmatch(r"https?://\S+", target):
            args = ["fetch", "--out", "out", "--timeout", str(FETCH_TIMEOUT)]
            if key:
                args += ["--key", key]
            args.append(target)
        else:
            # always handed over as a file: never as an option or a path of this server
            pathlib.Path(work, "snippet.lua").write_text(target, encoding="utf-8")
            args = ["fetch", "--out", "out", "--timeout", str(FETCH_TIMEOUT), "snippet.lua"]
        code, tail = _run(args, work, FETCH_TIMEOUT + 45, test)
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
    return True, note, {("tro_test" if test else "tro") + "_fetch.zip": data}
