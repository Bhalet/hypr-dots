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


-- Start here
hl.config({

  -- Basic Border and spacing
  general = {
    border_size = 1,
    gaps_in = 2,
    gaps_out = 4,
    col = {active_border = 0x80CBC4ff, inactive_border = 0x64748baa,},
  },

  decoration = {
    rounding = 5,
    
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
