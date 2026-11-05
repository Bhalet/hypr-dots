-- =========================
-- Startup Apps and Services
-- =========================



local user_startup_helper = nil
do
  local source = (debug.getinfo(1, "S") or {}).source or ""
  local source_path = source:match("^@(.+)$")
  local source_dir = source_path and source_path:match("^(.*)/[^/]+$") or nil
  local home = os.getenv("HOME") or ""
  local candidate_paths = {
    source_dir and (source_dir .. "/../lua/user_startup_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/lib/user_startup_helper.lua") or nil,
  }

  local tried_paths = {}
  for _, helper_path in ipairs(candidate_paths) do
    if helper_path then
      table.insert(tried_paths, helper_path)
      local f = io.open(helper_path, "r")
      if f then
        f:close()
        local loaded_ok, loaded_helpers = pcall(dofile, helper_path)
        if loaded_ok and type(loaded_helpers) == "table" and loaded_helpers.exec_once then
          user_startup_helper = loaded_helpers
          break
        end
      end
    end
  end

  if not user_startup_helper then
    error("Failed to load user_startup_helper.lua from: " .. table.concat(tried_paths, ", "))
  end
end

local exec_once = user_startup_helper.exec_once



-- Edit Here
local startup_list = {

  -- Wallpaper
  "awww-daemon --format xrgb",

  -- Startup
  "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
  "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",

  -- Startup apps
  "nm-applet --indicator",
  "swaync",
  "blueman-applet",
  "waybar",
  "fcitx5 -d",  

  -- Clipboard
  "wl-paste --type text --watch cliphist store",
  "wl-paste --type image --watch cliphist store",

  -- GTK
  -- "gsettings set org.gnome.desktop.interface gtk-theme Breeze-Dark",
  -- "gsettings set org.gnome.desktop.interface color-scheme \"prefer-dark\" ", 
}


local function run_startup_commands()
  for _, cmd in ipairs(startup_list) do
    exec_once(cmd)
  end
end

if hl and hl.on then
  hl.on("hyprland.start", run_startup_commands)
else
  -- Compatibility fallback for older/limited runtimes without hl.on.
  run_startup_commands()
end


