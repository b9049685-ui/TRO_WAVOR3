# T_W runtime configuration. Keep secrets in environment variables.
import os
TOKEN = (os.environ.get("DISCORD_TOKEN") or os.environ.get("DISCORD_BOT_TOKEN") or "").strip()
CHANNEL_IDS = [1568664532950454322, 1583790475100553296]
OWNER_IDS = [1581441827553284168, 1355886688697585686, 1348665533217771632, 1569070457276338398, 1572352242672078848]
OWNER_ID = OWNER_IDS[0]
GROQ_API_KEY = os.environ.get("GROQ_API_KEY", "").strip()
DEEPSEEK_KEYS = [x.strip() for x in os.environ.get("DEEPSEEK_KEYS", "").split(",") if x.strip()]
NVIDIA_API_KEY = os.environ.get("NVIDIA_API_KEY", "").strip()
NVIDIA_MODEL = os.environ.get("NVIDIA_MODEL", "deepseek-ai/deepseek-v4-flash-0731")
