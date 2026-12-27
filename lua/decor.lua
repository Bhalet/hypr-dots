-- ===========
-- Decorations
-- ===========


-- ==============
-- Color Examples
-- #64748B -- Muted slate
-- #A78BFA -- Soft lavender
-- #7DD3FC -- Ice blue
-- #A3B18A -- Sage
-- #D6A6E8 -- Dusty pink
-- #E5C07B -- Warm amber
-- #80CBC4 -- Teal
-- #C0CAF5 -- Periwinkle


local home = os.getenv("HOME") or ""
local helper_path = home .. "/.config/hypr/lib/user_decorations_helper.lua"
local ok, helper = pcall(dofile, helper_path)
local wallust = (ok and helper and helper.load_wallust_colors)
  and helper.load_wallust_colors(home .. "/.config/hypr/wallust/wallust-hyprland.conf")
  or {}

local active_col = wallust.color12 or "0x80CBC4ff"
local inactive_col = wallust.color10 or "0x64748ba"

local has_option = (ok and helper and helper.has_config_option) or function()
  return false
end

-- Start here
hl.config({

  -- Basic Border and spacing
  general = {
    border_size = 1,
    gaps_in = 1,
    gaps_out = 2,
    col = 
    {active_border = active_col,
    inactive_border = inactive_col,
    },
  },

  decoration = {
    rounding = 4,
    
    active_opacity = 1.0,
    inactive_opacity = 0.9,
    fullscreen_opacity = 1.0,

    dim_inactive = true,
    dim_strength = 0.1,
    dim_special = 0.8,

    motion_blur = {enabled = false},
    wobble = {enabled = false},

    shadow = {
      enabled = false,
      range = 3,
      render_power = 1,

      color = 0x7dd3fcee,
      color_inactive = 0x64748baa,
    },

    blur = {
      enabled = true,
      variant = kawase,
      size = 4,
      passes = 2,
      brightness = 1,
      contrast = 1,
      noise = 0,
      ignore_opacity = true,
      new_optimizations = true,
      special = true,
      popups = true,
      input_methods = false,

    },
  },


})
