"""Static Luraph prototype-constant extraction in the 6Vms dump format.

Runs the same safe capture pipeline as :mod:`luraph_auto` (unpack -> safe
Lune capture -> typed full IR) and then emits a ``luraph-constants.lua`` file:

    -- 6Vms Luraph Consts — recovered static prototype constants
    return {
        protos = {
            [0] = {
                strings  = { [0] = "..." , ... },   -- unique string operands
                numbers  = { [0] = 123, ... },      -- unique numeric operands
                booleans = { [0] = false, ... },    -- unique boolean operands
                imports  = { [0] = { import = { k } }, ... },  -- indexes into the wrapper string pool
                closures = { [0] = { closure = N }, ... },     -- referenced prototypes
            },
            ...
        },
        wrapper_values = {
            [i] = { strings = { [0] = "<global pool string>" } },
            [j] = { proto_references = { [0] = { proto = N }, ... } },
        },
    }

Protected bytecode is never invoked: the payload-disabled capture hook used by
:func:`luraph_capture.run_capture` only reads prototype/constant structure.
"""
from __future__ import annotations

from pathlib import Path
from typing import Callable, Optional, Union
import json
import math
import os
import shutil
import tempfile
import time

from . import luraph_loader as luraph
from . import luraph_capture, luraph_full

HEADER = "-- 6Vms Luraph Consts - recovered static prototype constants\n"


class ConstantsError(RuntimeError):
    """Raised when the static capture cannot recover prototype constants."""


def _emit(callback: Optional[Callable[[str], None]], message: str) -> None:
    if callback is not None:
        callback(message)


def _lua_str(value: str) -> str:
    """Lossless readable Lua string literal (mirrors luraph_full.lua_quote)."""
    raw = value.encode("utf-8", "surrogateescape")
    pieces = ['"']
    for b in raw:
        if b == 34:
            pieces.append('\\"')
        elif b == 92:
            pieces.append('\\\\')
        elif b == 10:
            pieces.append('\\n')
        elif b == 13:
            pieces.append('\\r')
        elif b == 9:
            pieces.append('\\t')
        elif 32 <= b <= 126:
            pieces.append(chr(b))
        else:
            pieces.append("\\%03d" % b)
    pieces.append('"')
    return "".join(pieces)


def _fmt_number(value) -> str:
    if isinstance(value, float):
        if math.isnan(value):
            return "(0/0)"
        if math.isinf(value):
            return "math.huge" if value > 0 else "-math.huge"
        if value.is_integer():
            return repr(int(value))
        return repr(value)
    return repr(value)


def _collect_proto_operands(proto: luraph_full.Proto):
    """Yield every non-nil typed operand cell across a prototype's instructions."""
    for ins in proto.instructions:
        for cell in (ins.e, ins.p, ins.o, ins.h, ins.underscore, ins.b):
            if cell is None:
                continue
            yield cell


def _unique_operands(proto: luraph_full.Proto):
    """Return per-type unique operand lists in first-appearance order.

    Returns (strings, numbers, booleans, closures) where closures is a sorted
    list of referenced proto ids.  Ordering is stable: first unique occurrence
    in instruction order wins; numbers keep integer vs. float identities.
    """
    strings: list = []
    numbers: list = []
    booleans: list = []
    closures: list = []
    seen_s: set = set()
    seen_n: set = set()
    seen_b: set = set()
    seen_c: set = set()
    for cell in _collect_proto_operands(proto):
        if isinstance(cell, str):
            if cell not in seen_s:
                seen_s.add(cell)
                strings.append(cell)
        elif isinstance(cell, bool):
            if cell not in seen_b:
                seen_b.add(cell)
                booleans.append(cell)
        elif isinstance(cell, luraph_full.ProtoRef):
            if cell.id not in seen_c:
                seen_c.add(cell.id)
                closures.append(cell.id)
        elif isinstance(cell, (int, float)):
            key = (type(cell).__name__, cell)
            if key not in seen_n:
                seen_n.add(key)
                numbers.append(cell)
    return strings, numbers, booleans, closures


def _count_occurrences(proto: luraph_full.Proto, needle) -> int:
    n = 0
    for cell in _collect_proto_operands(proto):
        if type(cell) is type(needle) and cell == needle:
            n += 1
    return n


def _multiplicity(proto: luraph_full.Proto, value) -> str:
    n = _count_occurrences(proto, value)
    return " -- x%d" % n if n > 1 else ""


def _emit_list(values, fmt, proto=None, prefix="    "):
    lines = []
    for i, v in enumerate(values):
        mult = _multiplicity(proto, v) if proto is not None else ""
        lines.append("%s[%d] = %s,%s" % (prefix, i, fmt(v), mult))
    return lines


def _build_wrapper_pool(program: luraph_full.Program):
    """Build the global string pool used by ``imports``.

    Every distinct string constant across the whole prototype tree gets a slot
    in ``wrapper_values``.  A proto's ``imports`` then list the pool indexes
    of the strings it references, mirroring the 6Vms import layout.
    """
    pool = []
    seen = set()
    for pid in sorted(program.protos):
        proto = program.protos[pid]
        for cell in _collect_proto_operands(proto):
            if isinstance(cell, str) and cell not in seen:
                seen.add(cell)
                pool.append(cell)
    return pool


def _parse_strings_txt(strings_txt: str) -> list:
    strings = []
    seen_s = set()
    for line in strings_txt.splitlines():
        line = line.strip()
        if not line:
            continue
        if "] [string] " in line:
            s = line.split("] [string] ", 1)[1]
        elif line.startswith("["):
            s = line.split("]", 1)[1].lstrip()
            if s.startswith("[string] "):
                s = s[len("[string] "):]
        else:
            s = line
        if s not in seen_s and s != "" and _readable(s):
            seen_s.add(s)
            strings.append(s)
    return strings


def _readable(s: str, min_len: int = 2, max_len: int = 100000, ratio: float = 0.70) -> bool:
    """Mirror the runtime logger's ``readable()``: reject tiny/binary blobs."""
    if not isinstance(s, str) or not s:
        return False
    if len(s) < min_len or len(s) > max_len:
        return False
    printable = sum(1 for b in s.encode("utf-8", "replace") if 32 <= b < 127)
    return printable / len(s.encode("utf-8", "replace")) >= ratio


def _parse_typed_tsv(constants_tsv: str):
    """Parse typed signature rows from a runtime constants/protos dump.

    Accepts the ``luraph_constants_dump.tsv`` (``type\\tvalue`` header then one
    signature per line) and the ``luraph_protos_dump.tsv`` (``codefield`` header
    with ``i\\t<idx>\\t<sig>`` + ``f<field>=<sig>`` tokens).  Every tab token is
    scanned for ``string_hex:`` / ``number:`` / ``boolean:`` signatures.

    Returns ``(strings, numbers, booleans)`` — ``strings`` are the decoded
    constant strings (the real constants), in first-seen order.
    """
    strings: list = []
    numbers: list = []
    booleans: list = []
    seen_s: set = set()
    seen_n: set = set()
    seen_b: set = set()

    def take(sig: str):
        if sig.startswith("number:"):
            raw = sig[len("number:"):].strip()
            try:
                num = float(raw)
                if num.is_integer() and abs(num) <= 2**53:
                    num = int(num)
                key = (type(num).__name__, num)
                if key not in seen_n:
                    seen_n.add(key)
                    numbers.append(num)
            except ValueError:
                pass
        elif sig.startswith("boolean:"):
            b = sig[len("boolean:"):].strip() == "true"
            if b not in seen_b:
                seen_b.add(b)
                booleans.append(b)
        elif sig.startswith("string_hex:"):
            raw = sig[len("string_hex:"):].strip()
            try:
                s = bytes.fromhex(raw).decode("utf-8", "replace")
            except ValueError:
                return
            if s not in seen_s and s != "" and _readable(s):
                seen_s.add(s)
                strings.append(s)

    for line in constants_tsv.splitlines():
        line = line.strip()
        if not line:
            continue
        if line.startswith("type\tvalue") or line.startswith("codefield"):
            continue
        for token in line.split("\t"):
            token = token.strip()
            if not token:
                continue
            # protos dump field tokens look like `f7=number:5`
            if token.startswith("f") and "=" in token:
                token = token.split("=", 1)[1]
            if token.startswith(("number:", "boolean:", "string_hex:")):
                take(token)
    return strings, numbers, booleans


def _render_runtime_dump(strings, numbers, booleans, include_wrapper: bool = False) -> str:
    """Render the 6Vms dump layout for runtime-recovered constants.

    Avoids the identity-import noise of the static builder (which shares one
    pool across many protos): with a single proto the imports list would just
    mirror the string list.  A wrapper_values mirror is redundant here too —
    every string already lives in ``protos[0].strings``, so it is only
    produced on request.
    """
    out = [HEADER, "", "return {"]
    out.append("    protos = {")
    out.append("        [0] = {")
    if strings:
        out.append("            strings = {")
        out.extend(_emit_list(strings, _lua_str, prefix="                "))
        out.append("            },")
    if numbers:
        out.append("            numbers = {")
        out.extend(_emit_list(numbers, _fmt_number, prefix="                "))
        out.append("            },")
    if booleans:
        out.append("            booleans = {")
        out.extend(_emit_list(booleans, lambda b: "true" if b else "false", prefix="                "))
        out.append("            },")
    out.append("        },")
    out.append("    },")
    if include_wrapper and strings:
        out.append("    wrapper_values = {")
        for i, s in enumerate(strings):
            out.append("        [%d] = {" % i)
            out.append("            strings = {")
            out.append('                [0] = %s,' % _lua_str(s))
            out.append("            },")
            out.append("        },")
        out.append("    },")
    out.append("}")
    out.append("")
    return "\n".join(out)


def dump_from_strings(strings_txt: str) -> str:
    """Render the 6Vms constants dump from just the runtime strings dump."""
    strings = _parse_strings_txt(strings_txt)
    return _render_runtime_dump(strings, [], [])


def dump_from_runtime(constants_tsv: str, strings_txt: str) -> str:
    """Render the 6Vms constants dump from runtime logger dumps.

    Parses ``luraph_constants_dump.tsv`` (``type\\tvalue`` rows with the
    logger's typed signatures) or a ``luraph_protos_dump.tsv`` (``codefield``
    rows) and ``luraph_strings_dump.txt`` (``[N] [string] <value>`` rows) and
    renders the same dump layout.  Constant strings are decoded from
    ``string_hex:`` signatures when present; the strings dump only adds what
    the typed dump didn't already carry.

    If the TSV carries nothing usable (missing, empty, or bad layout) the
    strings file alone is rendered — same output format, strings only.
    """
    tsv_strings, numbers, booleans = _parse_typed_tsv(constants_tsv)
    txt_strings = _parse_strings_txt(strings_txt)
    if not tsv_strings and not numbers and not booleans:
        return _render_runtime_dump(txt_strings, [], [])
    seen = set(tsv_strings)
    strings = list(tsv_strings)
    for s in txt_strings:
        if s not in seen:
            seen.add(s)
            strings.append(s)
    return _render_runtime_dump(strings, numbers, booleans)


def dump_from_runtime_files(constants_path, strings_path) -> str:
    """Read runtime logger dump files (constants.tsv or protos.tsv + strings.txt).

    The constants file is optional: when it is missing, empty, or not a typed
    dump, the strings dump alone is rendered in the same output format.
    """
    try:
        if constants_path and os.path.exists(constants_path):
            with open(constants_path, encoding="utf-8", errors="replace") as fh:
                c = fh.read()
        else:
            c = ""
    except OSError:
        c = ""
    with open(strings_path, encoding="utf-8", errors="replace") as fh:
        s = fh.read()
    return dump_from_runtime(c, s)


def build_constants_dump(program: luraph_full.Program, root_protos=None) -> str:
    """Render the 6Vms constants dump for a recovered Program."""
    pool = _build_wrapper_pool(program)
    pool_index = {s: i for i, s in enumerate(pool)}

    out = [HEADER, "", "return {"]
    out.append("    protos = {")

    for pid in sorted(program.protos):
        proto = program.protos[pid]
        strings, numbers, booleans, closures = _unique_operands(proto)
        strings_idx = [pool_index[s] for s in strings]

        out.append("        [%d] = {" % pid)
        if proto.parent != -1:
            out.append("            parent = %d," % proto.parent)
        if strings:
            out.append("            strings = {")
            out.extend(_emit_list(strings, _lua_str, proto=proto, prefix="                "))
            out.append("            },")
        if numbers:
            out.append("            numbers = {")
            out.extend(_emit_list(numbers, _fmt_number, proto=proto, prefix="                "))
            out.append("            },")
        if booleans:
            out.append("            booleans = {")
            out.extend(_emit_list(booleans, lambda b: "true" if b else "false", proto=proto, prefix="                "))
            out.append("            },")
        if strings_idx:
            out.append("            imports = {")
            for i, idx in enumerate(strings_idx):
                mult = " -- x%d" % _count_occurrences(proto, strings[i]) if _count_occurrences(proto, strings[i]) > 1 else ""
                out.append("                [%d] = { import = { %d } },%s" % (i, idx, mult))
            out.append("            },")
        if closures:
            out.append("            closures = {")
            for i, cid in enumerate(closures):
                out.append("                [%d] = { closure = %d }," % (i, cid))
            out.append("            },")
        out.append("        },")

    out.append("    },")
    out.append("    wrapper_values = {")

    roots = root_protos if root_protos is not None else [
        pid for pid, p in program.protos.items() if p.parent == -1
    ]
    root_refs = set()
    for pid in roots:
        for cell in _collect_proto_operands(program.protos[pid]):
            if isinstance(cell, luraph_full.ProtoRef):
                root_refs.add(cell.id)
    root_refs = sorted(root_refs)

    table = {}
    for i, s in enumerate(pool):
        table[i] = ("strings", s)
    if root_refs:
        slot = max([0] + list(table.keys())) + 1
        table[slot] = ("refs", root_refs)

    for idx in sorted(table):
        kind, val = table[idx]
        out.append("        [%d] = {" % idx)
        if kind == "strings":
            out.append("            strings = {")
            out.append('                [0] = %s,' % _lua_str(val))
            out.append("            },")
        else:
            out.append("            proto_references = {")
            for i, cid in enumerate(val):
                out.append("                [%d] = { proto = %d }," % (i, cid))
            out.append("            },")
        out.append("        },")

    out.append("    },")
    out.append("}")
    out.append("")
    return "\n".join(out)


def write_constants_dump(program: luraph_full.Program, output_dir: Union[str, Path],
                         root_protos=None) -> dict:
    """Write ``luraph-constants.lua`` plus a JSON copy into *output_dir*."""
    output = Path(output_dir)
    output.mkdir(parents=True, exist_ok=True)
    text = build_constants_dump(program, root_protos=root_protos)
    luafile = output / "luraph-constants.lua"
    luafile.write_text(text, encoding="utf-8", errors="surrogateescape")
    jsonfile = output / "constants.json"
    jsonfile.write_text(
        json.dumps(
            {
                "protos": {
                    str(pid): {
                        "parent": p.parent,
                        "instructions": len(p.instructions),
                    }
                    for pid, p in program.protos.items()
                },
                "pool_count": len(_build_wrapper_pool(program)),
            },
            indent=2, sort_keys=True,
        ) + "\n",
        encoding="utf-8",
    )
    return {
        "file": luafile.name,
        "bytes": len(text),
        "protos": len(program.protos),
        "instructions": program.instruction_count,
    }


def run_constants(
    input_path: Union[str, Path],
    output_dir: Union[str, Path],
    *,
    runtime: Union[str, list] = "lune",
    timeout: int = 300,
    force: bool = False,
    keep_failed: bool = False,
    progress: Optional[Callable[[str], None]] = None,
) -> dict:
    """Unpack -> safe capture -> emit the 6Vms constants dump."""
    source_path = Path(input_path)
    output = Path(output_dir)
    if not source_path.is_file():
        raise ConstantsError("input file does not exist: %s" % source_path)
    if output.exists() and not force:
        raise ConstantsError("output already exists (use --force): %s" % output)

    source = source_path.read_text(encoding="utf-8", errors="surrogateescape")
    output.parent.mkdir(parents=True, exist_ok=True)
    stage = Path(tempfile.mkdtemp(prefix=output.name + ".partial-", dir=str(output.parent)))
    started = time.monotonic()
    try:
        artifacts = stage / "artifacts"
        artifacts.mkdir()

        _emit(progress, "[1/3] statically unpacking loader")
        vm_source, bytecode = luraph.unpack(source)
        vm_path = artifacts / "interpreter.vm.luau"
        bytecode_path = artifacts / "bytecode.bin"
        vm_path.write_bytes(vm_source)
        bytecode_path.write_bytes(bytecode)

        _emit(progress, "[2/3] safely capturing prototypes (payload disabled)")
        capture = luraph_capture.run_capture(
            vm_path,
            bytecode_path,
            artifacts,
            runtime=runtime,
            timeout=timeout,
            progress=progress,
        )

        _emit(progress, "[3/3] extracting per-prototype constants")
        program = luraph_full.load_full_ir(capture.full_ir)
        manifest = write_constants_dump(program, stage)

        if output.exists():
            shutil.rmtree(output)
        os.replace(str(stage), str(output))
        elapsed = time.monotonic() - started
        return {
            "format_version": 1,
            "payload_executed": False,
            "prototypes": manifest["protos"],
            "instructions": manifest["instructions"],
            "constants_file": str(output / manifest["file"]),
            "bytes": manifest["bytes"],
            "elapsed_seconds": round(elapsed, 3),
            "manifest": manifest,
        }
    except Exception:
        if keep_failed:
            note = stage / "FAILED.txt"
            note.write_text(
                "Constant extraction did not complete. Directory may contain "
                "sensitive decoded artifacts; review before sharing.\n",
                encoding="utf-8",
            )
        else:
            shutil.rmtree(stage, ignore_errors=True)
        raise


def os_replace(src, dst):
    import os as _os
    _os.replace(str(src), str(dst))