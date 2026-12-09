-- Hyprland 0.57.2 Native Lua Configuration
-- Modernized from By-LeyzS Arch Hyprland Dotfiles for Dell Inspiron 15 3520

local home = os.getenv("HOME") or ""
local config_dir = (os.getenv("XDG_CONFIG_HOME") or (home .. "/.config")) .. "/hypr"
package.path = config_dir .. "/?.lua;" .. config_dir .. "/?/init.lua;" .. package.path

-- Load profile state first so downstream modules adapt to Aesthetic vs Battery mode
local power = require("modules.power")
local theme = require("modules.theme")

require("modules.environment")
require("modules.monitors")(power)
require("modules.appearance")(power, theme)
require("modules.animations")(power)
require("modules.input")
require("modules.gestures")
require("modules.workspaces")
require("modules.rules")
require("modules.keybinds")
require("modules.autostart")(power)

-- Optional machine-local overrides (gitignored)
pcall(require, "local.overrides")
