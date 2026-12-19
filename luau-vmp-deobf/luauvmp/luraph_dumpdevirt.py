"""Runtime-dump -> devirtualisation bridge.

The static `luraph-full` pipeline can only recover VMs whose loader decrypts
its payload without a live Roblox environment.  For everything else (any other
Luraph build / version), the 6Vms runtime logger (`luraph_runtime_logger.lua`)
captures the actual VM tables from a live executor into:

  luraph_protos_dump.tsv     proto/instruction rows, one `i <idx> <op> f#=v` per op
  luraph_strings_dump.txt    `[idx] [string] value` lines

This module converts those dumps into the stage-2 devirtualiser format
(`idx: op=N F=.. g=.. b=.. D=.. L=.. K=..`) and runs stages 2-4 exactly like
`cmd_luraph_devirt`, so devirtualisation works regardless of the source
version/build.
"""
import re


def _decode_hex(s):
    try:
        return bytes.fromhex(s).decode("utf-8", errors="replace")
    except (ValueError, TypeError):
        return s


def convert_strings(text):
    """`[1] [string] hello` -> {1: 'hello'}."""
    strings = {}
    for line in text.splitlines():
        line = line.strip()
        if not line:
            continue
        m = re.match(r'^\[(\d+)\] \[(string|number|boolean|nil|table|function|thread|userdata)\]\s*(.*)$', line)
        if not m:
            continue
        idx = int(m.group(1))
        typ = m.group(2)
        val = m.group(3)
        if typ == 'string':
            strings[idx] = val
    return strings


def convert_protos(text):
    """Logger TSV -> list of stage-2 instruction dicts.

    Each proto block is:
        codefield <field> / roots <n>
        proto <id> <codelen> <score> <field>
        i <idx> <opval> f1=.. f2=.. ... f64=..
        endproto

    opval is a value signature like `number:153` / `string_hex:..` / `nil`.
    Columns F..K map to f1..f6 (the heuristically recovered code field is
    skipped by the logger, so the register arrays are f1,f2,f3,f4,f5,f6).
    """
    instrs = []
    current = None
    fields = {}
    for raw in text.splitlines():
        line = raw.rstrip("\n")
        if not line:
            continue
        if line.startswith("codefield\t") or line.startswith("roots\t"):
            continue
        if line.startswith("proto\t"):
            current = []
            continue
        if line == "endproto":
            if current:
                instrs.extend(current)
            current = None
            continue
        if current is None:
            continue
        parts = line.split("\t")
        if not parts or parts[0] != "i" or len(parts) < 3:
            continue
        try:
            idx = int(parts[1])
        except (ValueError, IndexError):
            continue
        opval = parts[2]
        opnum = None
        if opval.startswith("number:"):
            try:
                opnum = int(opval.split(":", 1)[1].strip())
            except ValueError:
                opnum = None
        elif opval.startswith("string_hex:"):
            decoded = _decode_hex(opval.split(":", 1)[1].strip())
            try:
                opnum = int(decoded)
            except (ValueError, TypeError):
                opnum = None
        if opnum is None:
            continue
        for tok in parts[3:]:
            fm = re.match(r'^f(\d+)=(.+)$', tok)
            if fm:
                fields[int(fm.group(1))] = fm.group(2)
        def col(n):
            v = fields.get(n)
            if v is None:
                return "nil"
            if v.startswith("string_hex:"):
                return _decode_hex(v.split(":", 1)[1].strip())
            if v.startswith("number:"):
                return v.split(":", 1)[1].strip()
            if v.startswith("boolean:"):
                return v.split(":", 1)[1].strip()
            if v in ("table", "function", "thread", "userdata"):
                return "table"
            return v
        instrs.append({'idx': idx, 'op': opnum,
                       'F': col(1), 'g': col(2), 'b': col(3),
                       'D': col(4), 'L': col(5), 'K': col(6)})
    return instrs


def run(proto_text, strings_text):
    from . import luraph_devirt, luraph_pseudo, luraph_flow
    strings = convert_strings(strings_text)
    instrs = convert_protos(proto_text)
    dis = luraph_devirt.devirtualize(instrs, strings)
    parsed = luraph_pseudo.parse_disasm('\n'.join(dis))
    pseudo = luraph_pseudo.reconstruct(parsed, strings)
    flow = luraph_flow.reconstruct(parsed, strings)
    return dis, pseudo, flow
