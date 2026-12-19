local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline
local Ast = require('prometheus.ast')

local test_code = [[
local result = 0
for i = 1, 5 do
    result = result + i
end
]]

-- Test: no renaming at all, use original Vmify-only preset
local config = {
    LuaVersion = "Lua51",
    VarNamePrefix = "",
    NameGenerator = "Original",  -- uses original variable names
    PrettyPrint = false,
    Seed = 0,
    Steps = {{Name="Vmify"}},
}

-- Override rename to be a no-op
local ok, pipeline = pcall(Pipeline.fromConfig, Pipeline, config)
if not ok then
    -- Try without the NameGenerator setting
    config.NameGenerator = nil
    ok, pipeline = pcall(Pipeline.fromConfig, Pipeline, config)
end
if not ok then
    print("FAILED preset loading: " .. tostring(pipeline))
    return
end

-- Monkey-patch renameVariables to test without renaming
local originalRename = pipeline.renameVariables
pipeline.renameVariables = function(self, ast)
    -- Generate code directly
end

local ok2, out = pcall(pipeline.apply, pipeline, test_code, "test_baseline.lua")
if not ok2 then
    print("FAILED apply: " .. tostring(out))
    return
end

print(string.format("Output: %d bytes", #out))

-- Save
local f = io.open("test_baseline_out.lua", "w")
f:write(out)
f:close()

local fn, err = loadstring(out)
if not fn then
    print("COMPILE FAILED: " .. tostring(err))
    return
end

print("COMPILE OK")
local ok3, err3 = pcall(fn)
if not ok3 then
    print("RUN FAILED: " .. tostring(err3):match("^[^\n]+"))
else
    print("RUN OK")
end

-- Now test with Chaos + proper rename
pipeline.renameVariables = originalRename
pipeline.namegenerator = prometheus.Pipeline.NameGenerators.MangledShuffled

local ok4, out2 = pcall(pipeline.apply, pipeline, test_code, "test_baseline2.lua")
if not ok4 then
    print("FAILED apply2: " .. tostring(out4))
    return
end

print(string.format("Output2: %d bytes", #out2))
local fn2, err2 = loadstring(out2)
if not fn2 then
    print("COMPILE2 FAILED: " .. tostring(err2))
    return
end
print("COMPILE2 OK")
local ok5, err5 = pcall(fn2)
if not ok5 then
    print("RUN2 FAILED: " .. tostring(err5):match("^[^\n]+"))
else
    print("RUN2 OK")
end
