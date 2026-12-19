-- Test: Vmify only, no anti-env, no dead code, no renaming
local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline
local Ast = require('prometheus.ast')

local test_code = [[local r = 0 for i = 1, 5 do r = r + i end]]

local config = {
    LuaVersion = "Lua51",
    PrettyPrint = false,
    Seed = 1, -- fixed seed for reproducibility
    Steps = {{Name="Vmify"}},
}

local pipeline = Pipeline.fromConfig(Pipeline, config)
pipeline.VarNamePrefix = "" -- no prefix
-- Override rename to no-op
pipeline.renameVariables = function() end

local ok, out = pcall(pipeline.apply, pipeline, test_code, "test_minimal.lua")
if not ok then
    print("FAIL: " .. tostring(out))
    return
end

print(string.format("Output: %d bytes", #out))

-- Save
local f = io.open("_minimal_test.lua", "w")
f:write(out)
f:close()

local fn, err = loadfile("_minimal_test.lua")
if not fn then
    print("COMPILE: " .. tostring(err))
    return
end
print("COMPILE OK")
local ok2, err2 = pcall(fn)
if not ok2 then
    print("RUN: " .. tostring(err2):match("^[^\n]+"))
    -- Print first few lines
    for line in io.lines("_minimal_test.lua") do
        print(#line > 150 and line:sub(1,150).."..." or line)
    end
else
    print("RUN OK")
end
