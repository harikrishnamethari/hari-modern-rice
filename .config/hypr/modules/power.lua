-- Profile state reader (Aesthetic 120Hz vs Battery 60Hz)
local M = {}

local home = os.getenv("HOME") or ""
local state_dir = (os.getenv("XDG_STATE_HOME") or (home .. "/.local/state")) .. "/rice"

local function read_trimmed(path, default)
    local f = io.open(path, "r")
    if not f then
        return default
    end
    local val = f:read("*l")
    f:close()
    if not val or val == "" then
        return default
    end
    return val:match("^%s*(.-)%s*$")
end

function M.get_profile()
    local p = read_trimmed(state_dir .. "/profile", "aesthetic")
    if p ~= "aesthetic" and p ~= "battery" then
        return "aesthetic"
    end
    return p
end

function M.is_battery()
    return M.get_profile() == "battery"
end

function M.get_scale()
    local s = tonumber(read_trimmed(state_dir .. "/scale", "1.5"))
    if s == 1.0 or s == 1.25 or s == 1.5 then
        return s
    end
    return 1.5
end

return M
