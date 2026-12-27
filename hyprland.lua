-- =======================
-- Main Configuration File
-- =======================

-- Used For Sourcing external config files


local configHome = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
local hyprDir = configHome .. "/hypr"


-- For files under lua/
local function load_module(name)
  dofile(hyprDir .. "/lua/" .. name .. ".lua")
end

-- For files under UserConfig/
local function load_usr_module(name)
  dofile(hyprDir .. "/UserConfigs/" .. name .. ".lua")
end

-- Sourcing stranded files
local function load_single(name)
  dofile(hyprDir .. name .. ".lua")
end

-- In Lua workflow, runtime config is loaded from split files under:
--   ~/.config/hypr/configs/system_*.lua
--   ~/.config/hypr/UserConfigs/user_*.lua
-- via lua/user_overrides.lua. Base lua/*.lua modules are templates and should
-- not also be loaded directly here, or bindings/settings can be duplicated.

-- I dont know what the comments above mean

load_module("settings")
load_module("user_default")
load_module("monitors")
load_module("startup")
load_module("env_variables")
load_module("decor")
load_module("window_rules")
-- keybind_index must load before user_overrides, which loads every keybind file:
-- it records binds by hooking hl.bind, so it can only see the ones registered
-- after it. See lua/keybind_index.lua.
load_module("keybind_index")
load_module("user_overrides")

-- Every keybind file has been loaded by now, so render the list the rofi menu
-- reads. KeyBinds.sh re-renders through `hyprctl eval` before it runs, so a
-- failure here costs the bootstrap file, not the menu.
local keybind_index = rawget(_G, "KOOLDOTS_KEYBIND_INDEX")
if keybind_index and keybind_index.write_cache then
  pcall(keybind_index.write_cache, keybind_index)
end


