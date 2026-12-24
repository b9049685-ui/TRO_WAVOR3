"""Public access, token refill, admin .give, .allenv permission, ex-premium commands."""
import asyncio, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import harness as h
bot = h.bot

async def main():
    bot.TOKEN_FILE = bot.ROOT / "bot_tmp/t_e2e.json"; bot.TOS_FILE = bot.ROOT / "bot_tmp/tos_e2e.json"
    bot.TMP.mkdir(exist_ok=True); bot._token_store.clear()
    admin, user = bot.config.OWNER_IDS[-1], 555
    bot._tos_store.add(user)
    bot.ALLENV_STATE["allowed_users"] = []

    async def say(cmd, uid=user, target=None, channel=None):
        m, out = h.make_msg(cmd, False, uid)
        if target:
            t = h.MagicMock(id=target, bot=False, mention=f"<@{target}>", roles=[]); m.mentions = [t]
        if channel: m.channel.id = channel
        await bot.on_message(m); await asyncio.sleep(0.3)
        return " / ".join(h.summarize(out))

    assert admin == 1572352242672078848
    assert await say(".tokens", channel=1) == ""                       # other rooms ignored
    assert "**10** token" in await say(".tokens")                      # public, 10 to start
    r = await say(".allenv"); assert "allenvgrant" in r, r             # permission needed
    assert bot._get_tokens(user) == 10                                 # refusal is free
    for _ in range(10): await say(".b64")
    assert bot._get_tokens(user) == 0
    r = await say(".b64"); assert "30" in r or "31" in r, r
    r = await say(".give <@555> 5", target=555); assert "للإدارة" in r, r
    r = await say(".give <@555> 11", admin, target=555); assert "من 1 إلى 10" in r, r
    for _ in range(2): await say(".give <@555> 10", admin, target=555)  # no cooldown
    assert bot._get_tokens(user) == 20
    bot._token_store[str(user)] = {"tokens": 0, "empty_at": time.time() - 1801}
    assert bot._get_tokens(user) == 10                                 # refilled after 30 min
    bot._token_store[str(user)] = {"tokens": 3}
    assert bot._get_tokens(user) == 3                                  # no refill before empty
    for cmd in (".luraphdeobf", ".luraphdeobf2", ".luarmor2", ".moonveildeobf"):
        for _ in range(2):
            r = await say(cmd)
            assert "premium" not in r.lower() and "cooldown" not in r, (cmd, r)
    assert bot._get_tokens(user) == 3                                  # free
    assert "unlimited" in await say(".tokens", admin)
    print("ALL PASS")
    os._exit(0)

async def guard():
    try: await main()
    except BaseException:
        import traceback; traceback.print_exc(); os._exit(1)
asyncio.run(guard())
