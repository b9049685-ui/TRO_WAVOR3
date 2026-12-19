local os = os
local function runWithTimeout(code, timeout)
    local co = coroutine.create(function()
        local fn, err = loadstring(code)
        if not fn then return "compile: " .. tostring(err) end
        local ok, err2 = pcall(fn)
        if not ok then return "runtime: " .. tostring(err2) end
        return "OK"
    end)
    local ok3, result = coroutine.resume(co)
    if not ok3 then return "coro: " .. tostring(result) end
    if coroutine.status(co) == "suspended" then
        -- timed out or yielded
        return "TIMEOUT/yielded"
    end
    return result
end

local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline
local presets = require('src.presets')

local test_code = [[
local result = 0
for i = 1, 5 do
    result = result + i
end
-- Don't print to avoid Roblox-specific issues
]]

for name, config in pairs(presets) do
    io.write(string.format("Testing %s... ", name))
    local ok, pipeline = pcall(Pipeline.fromConfig, Pipeline, config)
    if not ok then
        print("FAIL preset")
        goto continue
    end
    local ok2, out = pcall(pipeline.apply, pipeline, test_code, "test_run_" .. name .. ".lua")
    if not ok2 then
        print("FAIL apply")
        goto continue
    end
    io.write(string.format("(%d bytes) ", #out))
    local result = runWithTimeout(out, 5)
    print(result)
    ::continue::
end
print("Done")
