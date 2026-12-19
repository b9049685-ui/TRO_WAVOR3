-- Patch pipeline to skip anti-env injection
local prometheus = require('src.prometheus')
local Pipeline = prometheus.Pipeline
local presets = require('src.presets')

local test_code = [[
local result = 0
for i = 1, 5 do
    result = result + i
end
]]

local function test_config(name, config)
    io.write(string.format("%-30s ", name))
    local pipeline = Pipeline.fromConfig(Pipeline, config)
    -- Remove the anti-env injection from the apply method
    local original_apply = pipeline.apply
    pipeline.apply = function(self, code, filename)
        -- Temporarily clear antiEnvCode so it doesn't get injected
        local old_apply = Pipeline.apply
        Pipeline.apply = function(self, code, filename)
            -- Skip antienv
            local ast = self.parser:parse(code)
            local sourceLen = #code
            -- Steps
            for i, step in ipairs(self.steps) do
                local newAst = step:apply(ast, self)
                if type(newAst) == "table" then
                    ast = newAst
                end
            end
            -- Dead code injection (skip for simplicity)
            -- Rename
            self:renameVariables(ast)
            code = self:unparse(ast)
            return "-- [[ 6Vms test ]]\n" .. code
        end
        local result = Pipeline.apply(self, code, filename)
        Pipeline.apply = old_apply
        return result
    end
    
    local ok, out = pcall(pipeline.apply, pipeline, test_code, name .. ".lua")
    if not ok then
        print("FAIL: " .. tostring(out):match("^[^\n]+"))
        return
    end
    
    io.write(string.format("(%d bytes) ", #out))
    local fn, err = loadstring(out)
    if not fn then
        print("COMPILE: " .. tostring(err))
        return
    end
    local ok2, err2 = pcall(fn)
    if not ok2 then
        print("RUNTIME: " .. tostring(err2):match("^[^\n]+"))
    else
        print("OK")
    end
end

for name, config in pairs(presets) do
    test_config(name, config)
end
print("Done")
