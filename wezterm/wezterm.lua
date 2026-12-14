local wezterm = require "wezterm"
local config = {}
config = wezterm.config_builder()
local is_windows = wezterm.target_triple == "x86_64-pc-windows-msvc"
local is_mac = wezterm.target_triple:find("apple") ~= nil
if is_windows then
  config.font_size = 12
  config.win32_system_backdrop = "Acrylic"
  config.default_prog = { "nu" }
end
if is_mac then
  config.font_size = 14
  config.macos_window_background_blur = 20
  config.macos_forward_to_ime_modifier_mask = "SHIFT|CTRL"
  config.default_prog = { "/opt/homebrew/bin/nu" }
end
config.set_environment_variables = { XDG_CONFIG_HOME = wezterm.home_dir .. "/dotfiles" }
config.use_ime = true
config.font = wezterm.font_with_fallback({ [[HackGen Console NF]] })
config.adjust_window_size_when_changing_font_size = false
config.hide_tab_bar_if_only_one_tab = true
config.text_background_opacity = 0.4
config.color_scheme = "Tokyo Night"
config.window_frame = { inactive_titlebar_bg = "none", active_titlebar_bg = "none", }
config.window_padding = { top = 0, right = 0, bottom = 0, left = 0 }
config.window_background_opacity = 0.4
config.initial_cols = 80
config.initial_rows = 50
local function window_resize(width, height)
  return wezterm.action_callback(function(window, _)
    local dims = window:get_dimensions()
    window:set_inner_size(dims.pixel_width + width, dims.pixel_height + height)
  end)
end
local add_size = 50
config.keys =
{
  { key = "LeftArrow",  mods = "ALT",  action = window_resize(-add_size, 0) },
  { key = "RightArrow", mods = "ALT",  action = window_resize(add_size, 0) },
  { key = "UpArrow",    mods = "ALT",  action = window_resize(0, -add_size) },
  { key = "DownArrow",  mods = "ALT",  action = window_resize(0, add_size) },
  { key = " ",          mods = "CTRL", action = wezterm.action.SendKey({ key = " ", mods = "CTRL" }) },
}
wezterm.on("user-var-changed", function(window, pane, name, value)
  if name == "nvim_raise" then
    pane:activate()
    window:focus()
  end
end)
return config
