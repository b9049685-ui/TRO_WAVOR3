local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline

local test_code = [[local r = 0 for i = 1, 5 do r = r + i end]]

local namegens = {"MangledShuffled", "Chaos", "Readable", "Mixed"}

for _, ng in ipairs(namegens) do
    local config = {
        LuaVersion = "Lua51",
        NameGenerator = ng,
        Steps = {{Name="Vmify"}},
    }
    io.write(string.format("%-20s ", ng))
    local ok, pipeline = pcall(Pipeline.fromConfig, Pipeline, config)
    if not ok then
        print("FAIL preset: " .. tostring(pipeline))
        goto continue
    end
    local ok2, out = pcall(pipeline.apply, pipeline, test_code, ng .. ".lua")
    if not ok2 then
        print("FAIL apply: " .. tostring(out):match("^[^\n]+"))
        goto continue
    end
    io.write(string.format("(%d bytes) ", #out))
    local fn, err = loadstring(out)
    if not fn then
        print("COMPILE: " .. tostring(err))
        goto continue
    end
    -- Run with timeout via coroutine
    local co = coroutine.create(function()
        local ok3, err3 = pcall(fn)
        if not ok3 then
            error(tostring(err3):match("^[^\n]+"))
        end
        return "OK"
    end)
    local ok4, result = coroutine.resume(co)
    if ok4 then
        if coroutine.status(co) == "dead" then
            print(result)
        else
            print("TIMEOUT")
        end
    else
        print("ERR: " .. tostring(result):match("^[^\n]+"))
    end
    ::continue::
end
print("Done")
