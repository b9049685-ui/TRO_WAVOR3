import re
s=open('bot.py',encoding='utf-8').read()
m=re.search(r"TOKEN_COMMANDS = \{(.*?)\}",s).group(1)
t=set(re.findall(r"'(\.[a-z0-9_]+)'",m))
a=set(re.findall(r'starts\("(\.[a-z0-9_]+)"\)',s))
skip={'.restart','.upd','.upload','.blacklist','.botallow','.botdeny','.genkey','.give','.whitelist','.revoke','.allenvgrant','.allenvrevoke','.redeem'}
print(' '.join(sorted((t|a)-skip)))
