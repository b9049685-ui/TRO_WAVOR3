local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline
local presets = require('src.presets')

local test_code = [[
local result = 0
for i = 1, 10 do
    result = result + i
end
print("Result:", result)
]]

for name, config in pairs(presets) do
    io.write(string.format("Testing %s... ", name))
    local ok, pipeline = pcall(Pipeline.fromConfig, Pipeline, config)
    if not ok then
        print(string.format("FAIL preset: %s", tostring(pipeline)))
        goto continue
    end
    local ok2, out = pcall(pipeline.apply, pipeline, test_code, "test_" .. name .. ".lua")
    if not ok2 then
        print(string.format("FAIL apply: %s", tostring(out)))
        goto continue
    end
    io.write(string.format("(%d bytes) ", #out))
    local ok3, err3 = loadstring(out)
    if not ok3 then
        print(string.format("FAIL compile: %s", tostring(err3)))
        goto continue
    end
    -- Don't run (anti-tamper may freeze)
    print("OK (compiles)")
    ::continue::
end
print("Done")
