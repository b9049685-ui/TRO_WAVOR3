local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline
local presets = require('src.presets')

local test_code = [[local function greet(name)
    print("Hello, " .. name .. "!")
end
greet("6Vms")
]]

for name, config in pairs(presets) do
    local ok, pipeline = pcall(Pipeline.fromConfig, Pipeline, config)
    if not ok then
        print("FAIL: " .. name .. " preset loading: " .. tostring(pipeline))
    else
        local ok2, result = pcall(pipeline.apply, pipeline, test_code, name .. ".lua")
        if not ok2 then
            print("FAIL: " .. name .. " apply: " .. tostring(result))
        else
            print(string.format("OK: %s -> %d bytes", name, #result))
        end
    end
end

print("Done")
