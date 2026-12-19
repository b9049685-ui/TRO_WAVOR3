"""Drive the real bot.on_message with fake Discord messages (no Discord connection)."""
import asyncio, os, sys, time, traceback, types, json
from unittest.mock import MagicMock, AsyncMock
os.environ.setdefault("DISCORD_TOKEN", "x")
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import aiohttp, discord
import bot

SAMPLE = open(os.path.join(os.path.dirname(__file__), "sample_obf.lua"), "rb").read()

class Att:
    def __init__(s, name, data): s.filename=name; s.url="http://localhost/"+name; s.size=len(data); s._d=data; s.content_type="text/plain"; s.id=1
    async def read(s): return s._d

def make_msg(content, atts=True, uid=None):
    uid = uid or bot.config.OWNER_IDS[0]
    out = []
    m = MagicMock()
    m.author = MagicMock(); m.author.id = uid; m.author.bot = False
    m.author.mention = f"<@{uid}>"; m.author.roles = []
    m.author.send = AsyncMock(side_effect=lambda *a, **k: out.append(("DM", a, k)))
    m.channel = MagicMock(); m.channel.id = bot.CHANNEL_IDS[0]
    m.channel.send = AsyncMock(side_effect=lambda *a, **k: out.append(("send", a, k)) or MagicMock(edit=AsyncMock(), delete=AsyncMock(), add_reaction=AsyncMock()))
    m.channel.typing = MagicMock()
    m.guild = None; m.mentions = []; m.reference = None; m.id = int(time.time()*1000)
    m.content = content
    m.attachments = [Att("sample.lua", SAMPLE)] if atts else []
    sent = MagicMock(edit=AsyncMock(side_effect=lambda *a, **k: out.append(("edit", a, k))), delete=AsyncMock(), add_reaction=AsyncMock())
    m.reply = AsyncMock(side_effect=lambda *a, **k: out.append(("reply", a, k)) or sent)
    m.add_reaction = AsyncMock(); m.remove_reaction = AsyncMock(); m.delete = AsyncMock()
    return m, out

def summarize(out):
    lines = []
    for kind, a, k in out:
        txt = " ".join(str(x) for x in a if isinstance(x, str))
        e = k.get("embed")
        if e is not None:
            txt += f" [{e.title or ''}] {e.description or ''}"
            for f in getattr(e, "fields", []): txt += f" | {f.name}: {f.value}"
        if k.get("content"): txt += " " + str(k["content"])
        for key in ("file",):
            f = k.get(key)
            if f is not None: txt += f" <file {getattr(f,'filename','?')}>"
        for f in k.get("files", []) or []: txt += f" <file {getattr(f,'filename','?')}>"
        lines.append(f"{kind}: {txt.strip()[:400]}")
    return lines

async def setup():
    bot.http = aiohttp.ClientSession()
    bot.bot.wait_until_ready = AsyncMock()
    bot.bot._connection.user = MagicMock(id=1, name="test")
    bot._load_token_data(); bot._load_keys(); bot._premium_data()
    await bot._spawn_workers()

async def run(cmd, atts=True, wait=int(os.environ.get("WAIT","20"))):
    m, out = make_msg(cmd, atts)
    err = None
    try:
        await asyncio.wait_for(bot.on_message(m), 30)
    except Exception:
        err = traceback.format_exc()
    # wait for worker output to settle
    t0 = time.time(); last = -1; stable = 0
    while time.time() - t0 < wait:
        await asyncio.sleep(1.5)
        if len(out) == last and len(out) > 0: stable += 1
        else: stable = 0
        last = len(out)
        if stable >= 3 and bot.queue.empty(): break
    return err, summarize(out)

async def main(cmds):
    await setup()
    res = {}
    for c in cmds:
        err, lines = await run(c)
        res[c] = {"err": err, "out": lines}
        print("=== ", c, "ERR" if err else "ok", flush=True)
        if err: print(err[-600:], flush=True)
        for l in lines[:6]: print("   ", l, flush=True)
    json.dump(res, open("/tmp/results.json", "w"), ensure_ascii=False, indent=1)
    os._exit(0)

if __name__ == "__main__":
    asyncio.run(main(sys.argv[1:]))
