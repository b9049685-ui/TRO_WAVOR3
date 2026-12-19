"""Per-environment peak memory (process + all children) when run through the .allenv adapter."""
import os, sys, threading, time
os.environ.setdefault("DISCORD_TOKEN", "x")
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import bot

def tree_rss_mb():
    me = os.getpid(); tot = 0
    kids = {me}
    ppid = {}
    for p in os.listdir("/proc"):
        if p.isdigit():
            try:
                st = open(f"/proc/{p}/stat").read().rsplit(")", 1)[1].split()
                ppid[int(p)] = int(st[1])
            except Exception: pass
    changed = True
    while changed:
        changed = False
        for p, pp in ppid.items():
            if pp in kids and p not in kids: kids.add(p); changed = True
    for p in kids:
        try:
            for l in open(f"/proc/{p}/status"):
                if l.startswith("VmRSS"): tot += int(l.split()[1]); break
        except Exception: pass
    return tot / 1024

src = open(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(__file__), "sample_obf.lua"), "rb").read()
base = tree_rss_mb(); print(f"baseline {base:.0f} MB, source {len(src)} bytes")
for env in bot.ALLENV_LABELS:
    peak = [0]; stop = [False]
    def mon():
        while not stop[0]:
            peak[0] = max(peak[0], tree_rss_mb()); time.sleep(0.05)
    t = threading.Thread(target=mon); t.start()
    t0 = time.time()
    try: ok, res, took = bot._run_allenv_adapter(env, src, "s.lua", [], 45)
    except Exception as e: ok, res, took = False, repr(e), 0
    stop[0] = True; t.join()
    print(f"{env:14s} peak {peak[0]:6.0f} MB  {time.time()-t0:5.1f}s  ok={ok}", flush=True)
os._exit(0)
