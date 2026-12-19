local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline

local test_code = [[local r = 0 for i = 1, 5 do r = r + i end]]

local config = {
    LuaVersion = "Lua51",
    NameGenerator = "MangledShuffled",
    Seed = 42,
    Steps = {{Name="Vmify"}},
}

local pipeline = Pipeline.fromConfig(Pipeline, config)
local out = pipeline:apply(test_code, "test_vm.lua")

local f = io.open("_vm_output.lua", "w")
f:write(out)
f:close()
print("Saved " .. #out .. " bytes")

-- Print the first 300 chars
print("--- BEGIN OUTPUT ---")
print(out:sub(1, 300))
print("--- END (truncated) ---")

-- Print the last 200 chars
print("--- END OF OUTPUT ---")
print(out:sub(-200))
