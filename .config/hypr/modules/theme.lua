-- Theme loader: prefers Matugen-generated themes/colors.lua, falls back to Tokyo Night
local ok, colors = pcall(require, "themes.colors")
if not ok or type(colors) ~= "table" then
    colors = require("themes.tokyo-night")
end
return colors
