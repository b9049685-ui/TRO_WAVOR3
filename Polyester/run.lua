-- CLI wrapper for the Polyester library: lua5.4 Polyester/run.lua <input> <output>
local here = (arg[0] or ""):match("^(.*)[/\\]") or "."
local q = dofile(here .. "/EMJKaQ.lua")
local ok, err = pcall(q.dump_file, arg[1], arg[2])
if not ok then
    io.stderr:write(tostring(err), "\n")
    os.exit(1)
end
