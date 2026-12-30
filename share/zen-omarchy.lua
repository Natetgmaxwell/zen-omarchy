-- Zen Omarchy · native Hyprland integration.
--
-- Tags every Zen Omarchy window as one of Omarchy's transparent windows, so
-- the browser gets the same compositor blur and window treatment as the
-- terminal. When the active theme ships a terminal opacity, that value is used;
-- otherwise Omarchy's standard active/inactive transparency applies. Omarchy's
-- window-opaque and window-glassy toggles load after this module and still
-- override the result.
--
-- The same module re-renders Zen's CSS when Hyprland reloads its config or
-- starts, because corner radius and panel gaps come from live Hyprland options
-- and do not change any theme file.

local home = os.getenv("HOME") or ""

local function render_theme()
  if hl and hl.exec_cmd then
    local local_bin = home .. "/.local/bin/zen-omarchy-theme"
    local quoted = "'" .. local_bin:gsub("'", "'\\''") .. "'"
    hl.exec_cmd(
      "if [ -x /usr/bin/zen-omarchy-theme ]; then"
        .. " /usr/bin/zen-omarchy-theme >/dev/null 2>&1"
        .. "; elif [ -x " .. quoted .. " ]; then"
        .. " " .. quoted .. " >/dev/null 2>&1"
        .. "; elif command -v zen-omarchy-theme >/dev/null 2>&1; then"
        .. " zen-omarchy-theme >/dev/null 2>&1"
        .. "; fi"
    )
  end
end

if hl and hl.on then
  hl.on("hyprland.start", render_theme)
  hl.on("config.reloaded", render_theme)
end

if not (o and o.transparent_window) then
  return
end

local function trim(value)
  return (value or ""):match("^%s*(.-)%s*$")
end

local function read(path)
  local file = io.open(path, "r")
  if not file then
    return nil
  end
  local text = file:read("*a")
  file:close()
  return text
end

-- Terminal opacity, in the order Omarchy terminals read their configs.
local function terminal_alpha(dir)
  local text = read(dir .. "/alacritty.toml")
  if text then
    local value = text:match("opacity%s*=%s*([%d%.]+)")
    if value then
      return tonumber(value)
    end
  end

  text = read(dir .. "/foot.ini")
  if text then
    -- The last alpha wins, as it does when foot reads the file.
    local found
    for value in ("\n" .. text):gmatch("\n%s*alpha%s*=%s*([%d%.]+)") do
      found = tonumber(value)
    end
    if found then
      return found
    end
  end

  text = read(dir .. "/ghostty.conf")
  if text then
    local value = text:match("background%-opacity%s*=%s*([%d%.]+)")
    if value then
      return tonumber(value)
    end
  end

  text = read(dir .. "/kitty.conf")
  if text then
    local value = text:match("background_opacity%s*=?%s*([%d%.]+)")
    if value then
      return tonumber(value)
    end
  end

  return nil
end

local function valid(value)
  return value and value >= 0.3 and value <= 1.0
end

local state = home .. "/.local/state/omarchy/current"
local theme = trim(read(state .. "/theme.name"))

local alpha
local dirs = { state .. "/theme" }
if theme ~= "" and theme ~= "." and theme ~= ".." and not theme:find("[/\\]") then
  dirs[#dirs + 1] = home .. "/.config/omarchy/themes/" .. theme
  dirs[#dirs + 1] = (os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/themes/" .. theme
end

for _, dir in ipairs(dirs) do
  alpha = terminal_alpha(dir)
  if valid(alpha) then
    break
  end
  alpha = nil
end

local opacity
if valid(alpha) then
  local value = string.format("%.3f", alpha):gsub("0+$", ""):gsub("%.$", "")
  opacity = value .. " " .. value
end


-- Zen dialogs and Picture-in-Picture. Omarchy's generic PiP rule already covers
-- the English and localized overlay titles; these explicit browser-class rules
-- keep Zen modal dialogs floating and PiP pinned/sized even when the class
-- matcher changes for Chromium web apps.
if o and o.window then
  o.window({
    class = "^(zen|zen-bin)$",
    title = "^(Print|Page Setup|Save As|Open File|Alert|Confirm|Prompt|Download|Full-Screen Warning)$",
  }, {
    float = true,
    center = true,
    size = { 875, 600 },
    tag = "+floating-window",
  })
  o.window({
    class = "^(zen|zen-bin)$",
    title = "^(Picture.?in.?[Pp]icture)$",
  }, {
    float = true,
    pin = true,
    size = { 600, 338 },
    keep_aspect_ratio = true,
    border_size = 0,
    move = { "(monitor_w-window_w-40)", "(monitor_h*0.04)" },
    tag = "+pip",
  })
end

-- Main Zen Omarchy windows end in "— Zen Omarchy"; taskbar-tab web apps end in
-- "in Zen Omarchy" and use their site's own Wayland class. Hyprland matches the
-- whole title, so lead with .* to cover both.
o.transparent_window({ title = ".*Zen Omarchy$" }, opacity)
