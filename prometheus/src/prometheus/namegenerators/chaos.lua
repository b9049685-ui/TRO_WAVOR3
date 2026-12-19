-- 6Vms Chaos Name Generator — blends hex suffixes, misleading patterns,
-- and underscore-heavy confusion for maximum anti-deobf

local util = require("prometheus.util");

local FUNNY_NAMES = {
    "index", "iterator", "length", "size", "key", "value", "data", "count",
    "string", "number", "byte", "char", "code", "bytecode", "opcode",
    "game", "players", "player", "workspace", "script", "module",
    "print", "warn", "error", "pcall", "xpcall", "type", "typeof",
    "tick", "wait", "spawn", "delay", "elapsed", "time",
    "loadstring", "load", "require", "import", "export",
    "new", "clone", "destroy", "remove", "create", "find",
    "get", "set", "has", "is", "do", "call", "apply", "bind",
    "class", "extends", "super", "constructor", "instance",
    "factory", "builder", "provider", "service", "manager",
    "config", "settings", "options", "setup",
    "render", "update", "draw", "frame", "delta",
    "x", "y", "z", "w", "u", "v", "i", "j", "k", "n", "m",
    "a", "b", "c", "d", "e", "f", "g", "h", "l", "o", "p", "q", "r", "s", "t",
}

local LETTERS = {"a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"}
local HEX_DIGITS = {"0","1","2","3","4","5","6","7","8","9","a","b","c","d","e","f"}

local function generateName(id, _, originalName)
    local variant = math.random(1, 6)
    if variant == 1 then
        return "_" .. string.format("0x%X", (id * math.random(1000, 9999)) % 0xFFFFFF)
    elseif variant == 2 then
        local prefix = string.rep("_", math.random(1, 3))
        return prefix .. LETTERS[math.random(#LETTERS)] .. tostring(id) .. "_" .. (FUNNY_NAMES[(id % #FUNNY_NAMES) + 1])
    elseif variant == 3 then
        local suffix = ""
        for _ = 1, math.random(2, 4) do
            suffix = suffix .. HEX_DIGITS[math.random(#HEX_DIGITS)]
        end
        return "_" .. suffix .. tostring(id)
    elseif variant == 4 then
        local nm = FUNNY_NAMES[(id % #FUNNY_NAMES) + 1]
        local scrambled = {}
        for i = 1, #nm do
            scrambled[i] = nm:sub(i, i)
        end
        util.shuffle(scrambled)
        local result = table.concat(scrambled)
        if result:match("^[^a-zA-Z_]") then
            result = "_" .. result
        end
        return result
    elseif variant == 5 then
        local nm = LETTERS[math.random(#LETTERS)]
        local len = math.random(3, 7)
        for _ = 1, len do
            nm = nm .. HEX_DIGITS[math.random(#HEX_DIGITS)]
        end
        return nm
    else
        local nm = FUNNY_NAMES[(id % #FUNNY_NAMES) + 1]
        if math.random() > 0.5 then
            return nm .. string.rep("_", math.random(1, 3))
        else
            return "_" .. nm
        end
    end
end

local function prepare(_)
    util.shuffle(FUNNY_NAMES)
end

return {
    generateName = generateName,
    prepare = prepare
};
