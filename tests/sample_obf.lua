-- hand-made weak obfuscation sample (Luau)
local _0x1 = {"\112\114\105\110\116", "\72\101\108\108\111\32\102\114\111\109\32\111\98\102\117\115\99\97\116\101\100", "\103\97\109\101"}
local function _d(t) local r = {} for i = 1, #t do r[#r+1] = string.char(t[i] - 3) end return table.concat(r) end
local _k = _d({115,117,108,113,119}) -- "print"
local _env = getfenv and getfenv() or _G
local junk = 0
for i = 1, 50 do junk = junk + ((i * 7) % 3) end
if junk > 1e9 then error("never") end
local _s = loadstring or load
local payload = "local a=1337 local b=a*2 print('payload', b) local http = (game and game:HttpGet) and 'http' or 'nohttp' print(http)"
local f = _s(payload)
if f then f() end
local msg = _0x1[2]
_env[_0x1[1]](msg)
local T = {} T.x = 5 T["y"] = 6
local function fib(n) if n < 2 then return n end return fib(n-1) + fib(n-2) end
print(fib(10), T.x + T.y, #msg)
