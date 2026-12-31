"""Runs tro2/lab.luau (Lune Roblox Lab, an offline Luau emulator) for the `.tro2` command."""
import os
import pathlib
import shutil
import signal
import subprocess
import tempfile

LAB = pathlib.Path(__file__).resolve().parent / "tro2" / "lab.luau"

SCRIPT_TIMEOUT = 60    # the lab's own limit for the script
RUN_TIMEOUT = 150      # seconds of real time before the whole run is killed
MAX_FILE = 8 * 1024 * 1024


def available() -> bool:
    return LAB.is_file() and shutil.which("lune") is not None


def _env() -> dict:
    # a clean environment: the scripts being logged must never be able to reach the bot's secrets
    return {
        "PATH": os.environ.get("PATH", "/usr/bin:/bin"),
        "HOME": os.environ.get("HOME", "/root"),
        "LANG": "C.UTF-8",
    }


def _read(path: pathlib.Path) -> bytes:
    with path.open("rb") as f:
        data = f.read(MAX_FILE + 1)
    if len(data) <= MAX_FILE:
        return data
    return data[:MAX_FILE - 64] + b"\n... (cut: too large for Discord)\n"


def run_log(source: bytes) -> tuple[bool, str, dict]:
    """Run a script in the lab. Returns (ok, message, {file name: bytes})."""
    with tempfile.TemporaryDirectory(prefix="tro2_") as work:
        root = pathlib.Path(work)
        shutil.copy(LAB, root / "lab.luau")
        (root / "script.luau").write_bytes(source)
        args = [shutil.which("lune"), "run", "-", "--self", "lab.luau", "--run", "script.luau",
                "--timeout", str(SCRIPT_TIMEOUT), "--max-events", "50000", "--trace",
                "--rebuild", "rebuilt.luau"]
        with (root / "lab.luau").open("rb") as lab, (root / "log.txt").open("wb") as out:
            proc = subprocess.Popen(args, cwd=work, env=_env(), stdin=lab, stdout=out,
                                    stderr=subprocess.STDOUT, start_new_session=True)
            try:
                code = proc.wait(timeout=RUN_TIMEOUT)
            except subprocess.TimeoutExpired:
                code = None
            finally:
                # also takes down the lab's worker process
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except OSError:
                    pass
                proc.wait(timeout=10)
        files = {}
        for name, shown in (("log.txt", "tro2_log.txt"), ("rebuilt.luau", "tro2_rebuilt.luau")):
            path = root / name
            if path.is_file() and path.stat().st_size:
                files[shown] = _read(path)
    if code is None:
        return False, "انتهى الوقت", files
    return code == 0, "" if code == 0 else "السكربت انتهى بخطأ، التفاصيل في السجل", files
