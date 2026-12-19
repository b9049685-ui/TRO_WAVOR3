local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline
local presets = require('src.presets')

local test_code = [[
local result = 0
for i = 1, 5 do
    result = result + i
end
]]

-- Make a minimal config
local function makeConfig(steps)
    return {
        LuaVersion = "Lua51",
        VarNamePrefix = "",
        NameGenerator = "Chaos",
        PrettyPrint = false,
        Seed = 0,
        Steps = steps,
    }
end

local function test(label, steps)
    io.write(string.format("%-40s ", label))
    local ok, pipeline = pcall(Pipeline.fromConfig, Pipeline, makeConfig(steps))
    if not ok then
        print("FAIL preset: " .. tostring(pipeline))
        return
    end
    local ok2, out = pcall(pipeline.apply, pipeline, test_code, "test_step.lua")
    if not ok2 then
        print("FAIL apply: " .. tostring(out))
        return
    end
    io.write(string.format("(%d bytes) ", #out))
    local fn, err = loadstring(out)
    if not fn then
        print("FAIL compile: " .. tostring(err))
        return
    end
    local ok3, err3 = pcall(fn)
    if not ok3 then
        print("FAIL run: " .. tostring(err3):match("^[^\n]+"))
    else
        print("OK")
    end
end

-- Test various combinations
test("Vmify only", {{Name="Vmify"}})
test("EncryptStrings only", {{Name="EncryptStrings"}})
test("EncryptStrings + Vmify", {{Name="EncryptStrings"}, {Name="Vmify"}})
test("AntiTamper only", {{Name="AntiTamper", Settings={UseDebug=false}}})
test("AntiTamper + Vmify", {{Name="AntiTamper", Settings={UseDebug=false}}, {Name="Vmify"}})
test("Vmify + EncryptStrings", {{Name="Vmify"}, {Name="EncryptStrings"}})
test("Vmify + AntiTamper", {{Name="Vmify"}, {Name="AntiTamper", Settings={UseDebug=false}}})
test("Vmify + Encrypt + AntiTamper", {{Name="Vmify"}, {Name="EncryptStrings"}, {Name="AntiTamper", Settings={UseDebug=false}}})
test("Encrypt + AntiTamper + Vmify", {{Name="EncryptStrings"}, {Name="AntiTamper", Settings={UseDebug=false}}, {Name="Vmify"}})
test("DOUBLE Vmify", {{Name="Vmify"}, {Name="Vmify"}})
test("Encrypt + AntiTamper + 2xVmify", {{Name="EncryptStrings"}, {Name="AntiTamper", Settings={UseDebug=false}}, {Name="Vmify"}, {Name="Vmify"}})
test("2xVmify + AddVararg + ConstArr + NumToExpr + WrapFunc", {
    {Name="Vmify"}, {Name="Vmify"},
    {Name="AddVararg"},
    {Name="ConstantArray", Settings={Threshold=1, StringsOnly=true, Shuffle=true, Rotate=true, LocalWrapperThreshold=0}},
    {Name="NumbersToExpressions", Settings={NumberRepresentationMutation=true}},
    {Name="WrapInFunction", Settings={Iterations=2}}
})

print("Done")
