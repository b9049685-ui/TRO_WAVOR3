import asyncio, os, sys
from unittest.mock import MagicMock, AsyncMock
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import harness as h
bot = h.bot

def inter(uid, values=None):
    i = MagicMock(); i.user = MagicMock(id=uid); i.data = {"values": values or []}
    i.response = MagicMock(); i.response.edit_message = AsyncMock(); i.response.send_message = AsyncMock()
    return i

async def main():
    bot.ALLENV_SETTINGS_FILE = bot.ROOT / "allenv_e2e.json"
    owner = bot.config.OWNER_IDS[0]
    # panel
    m, out = h.make_msg(".allenvcfg", False, owner)
    await bot.on_message(m)
    view = out and m.reply.call_args.kwargs["view"]
    print("panel items:", [type(c).__name__ for c in view.children])
    await view._on_select(inter(owner, ["lune", "6vms", "25ms"])); print("selected:", bot.ALLENV_STATE["selected"])
    await view._on_files(inter(owner)); print("mode:", bot.ALLENV_STATE["output_mode"])
    print("other user allowed:", await view.interaction_check(inter(999)))
    await view._on_all(inter(owner)); print("all:", len(bot.ALLENV_STATE["selected"]))
    await view._on_done(inter(owner)); print("saved file:", bot.ALLENV_SETTINGS_FILE.exists())
    print("batches 19:", [len(b) for b in bot._allenv_batches([(f"{i}.lua", b"x") for i in range(19)])],
          "8:", [len(b) for b in bot._allenv_batches([(f"{i}.lua", b"x") for i in range(8)])],
          "9:", [len(b) for b in bot._allenv_batches([(f"{i}.lua", b"x") for i in range(9)])])
    # run allenv, files mode, all envs
    await h.setup()
    for mode in ("files", "zip"):
        bot.ALLENV_STATE["output_mode"] = mode; bot.ALLENV_RUNTIME["cooldowns"].clear()
        m, out = h.make_msg(".allenv", True, owner)
        await bot.on_message(m)
        edits = [o for o in out if o[0] == "edit"]
        sends = [o for o in out if o[0] == "send"]
        print(f"[{mode}] progress edits:", len(edits))
        if edits:
            e = edits[-1][2]["embed"]; print("   last progress:", e.title, "|", e.description.replace("\n", " | ")[:200])
        for k, a, kw in sends:
            print("   channel.send:", kw.get("content", "")[:90], "files:", len(kw.get("files", [])))
        replies = [o for o in out if o[0] == "reply"]
        print("   new replies:", len(replies), "(1 = the progress message only)")
        for k, a, kw in edits:
            if kw.get("attachments"): print("   final edit has attachment:", kw["attachments"][0].filename, "| content:", kw.get("content"))
    os.remove(bot.ALLENV_SETTINGS_FILE)
    os._exit(0)
asyncio.run(main())
