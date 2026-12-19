import asyncio, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import harness as h
bot = h.bot
async def main():
    bot.TOKEN_FILE = bot.ROOT/"t_e2e.json"; bot.KEY_FILE = bot.ROOT/"k_e2e.json"; bot.PREMIUM_FILE = bot.ROOT/"p_e2e.json"
    bot._premium_store = {}
    bot.BOT_ACCESS_USERS.append(555); bot._tos_store.add(555)
    owner = bot.config.OWNER_IDS[0]
    async def say(c, uid, atts=False):
        m, out = h.make_msg(c, atts, uid)
        await bot.on_message(m); await asyncio.sleep(1); return h.summarize(out)
    print(await say(".genkey token 1 150", owner))
    key = list(bot._key_store)[-1]; print("key tokens:", bot._key_store[key]["tokens"])
    print(await say(f".redeem {key}", 555)); print(await say(".tokens", 555))
    print(await say(".genkey premium 1h 1", owner)); pk = list(bot._key_store)[-1]
    print(await say(f".redeem {pk}", 555)); print(await say(".tokens", 555), bot._has_stored_premium(555))
    os._exit(0)
asyncio.run(main())
