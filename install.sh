#!/usr/bin/env bash
# Zen Omarchy installer — no sudo; everything lives in $HOME.
set -euo pipefail

REPO="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ZEN_SOURCE="${ZEN_SOURCE:-/opt/zen-browser-bin}"
FORK="$HOME/.local/opt/zen-omarchy"

for cmd in cp zip unzip python3 install omarchy-theme-color; do
  command -v "$cmd" >/dev/null || { echo "missing: $cmd" >&2; exit 1; }
done
[[ -x "$ZEN_SOURCE/zen-bin" ]] || { echo "Zen not found at $ZEN_SOURCE" >&2; exit 1; }

say() { printf '\n==> %s\n' "$*"; }

say "Building Zen Omarchy runtime at $FORK"
rm -rf "$FORK"
mkdir -p "$(dirname "$FORK")"
cp -a "$ZEN_SOURCE" "$FORK"

python3 - "$FORK/application.ini" <<'PY'
import sys
path = sys.argv[1]
s = open(path, encoding="utf-8").read()
s = s.replace("Name=Zen\n", "Name=Zen Omarchy\n").replace("Vendor=Mozilla\n", "Vendor=Omarchy\n")
open(path, "w", encoding="utf-8").write(s)
PY

# Omarchy routes links through omarchy-browser.desktop, so a browser's own
# default check always sees omarchy-launch-browser and keeps prompting.
# Match Omarchy's browser policy by disabling the check in the fork runtime.
python3 - "$FORK/distribution/policies.json" <<'PY'
import json, os, sys
path = sys.argv[1]
os.makedirs(os.path.dirname(path), exist_ok=True)
try:
    data = json.load(open(path, encoding="utf-8"))
except FileNotFoundError:
    data = {}
data.setdefault("policies", {})["DontCheckDefaultBrowser"] = True
with open(path, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY

# Fork defaults and branding live inside browser/omni.ja's firefox.js/brand.ftl,
# so they are true fork defaults rather than a profile hack.
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/defaults/preferences" "$tmp/localization/en-US/branding" \
  "$tmp/chrome/browser/content/browser"
unzip -p "$FORK/browser/omni.ja" defaults/preferences/firefox.js \
  > "$tmp/defaults/preferences/firefox.js"
cat "$REPO/share/firefox-omarchy-prefs.js" >> "$tmp/defaults/preferences/firefox.js"
cp "$REPO/share/brand.ftl" "$tmp/localization/en-US/branding/brand.ftl"
unzip -p "$FORK/browser/omni.ja" chrome/browser/content/browser/browser.xhtml \
  > "$tmp/chrome/browser/content/browser/browser.xhtml"
python3 - "$tmp/chrome/browser/content/browser/browser.xhtml" <<'PY'
import sys
path = sys.argv[1]
s = open(path, encoding="utf-8").read()
needle = '<script src="chrome://browser/content/global-scripts.js"></script>'
tag = '\n  <script src="chrome://browser/content/omarchy-theme.js"></script>'
if tag not in s:
    if needle not in s:
        raise SystemExit("install.sh: browser.xhtml script anchor not found")
    s = s.replace(needle, needle + tag, 1)
    open(path, "w", encoding="utf-8").write(s)
PY
cp "$REPO/share/omarchy-theme.js" \
  "$tmp/chrome/browser/content/browser/omarchy-theme.js"
( cd "$tmp" && zip -q -r "$FORK/browser/omni.ja" \
    defaults/preferences/firefox.js \
    localization/en-US/branding/brand.ftl \
    chrome/browser/content/browser/browser.xhtml \
    chrome/browser/content/browser/omarchy-theme.js )

say "Installing launcher, theme engine, templates and live theme watcher"
install -Dm755 "$REPO/bin/zen-omarchy" "$HOME/.local/bin/zen-omarchy"
install -Dm755 "$REPO/bin/zen-omarchy-theme" "$HOME/.local/bin/zen-omarchy-theme"
install -Dm644 "$REPO/share/zen-userchrome.css.tpl" "$HOME/.config/omarchy/themed/zen-userchrome.css.tpl"
install -Dm644 "$REPO/share/zen-usercontent.css.tpl" "$HOME/.config/omarchy/themed/zen-usercontent.css.tpl"
# Live theme updates are built into browser.xhtml; the theme-set hook only
# finalizes the shell/Hyprland tokens after omarchy swaps the staged theme.
rm -f "$HOME/.config/omarchy/hooks/theme-set.d/zen-reload"
install -Dm755 "$REPO/share/theme-set.d/zen-omarchy-theme" \
  "$HOME/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme"

say "Installing native Hyprland integration (window opacity follows the active theme)"
install -Dm644 "$REPO/share/zen-omarchy.lua" "$HOME/.config/hypr/zen-omarchy.lua"
hyprland_config="$HOME/.config/hypr/hyprland.lua"
if [[ -f $hyprland_config ]]; then
  python3 - "$hyprland_config" <<'PY'
import sys

path = sys.argv[1]
text = open(path, encoding="utf-8").read()
require_line = 'require("hypr.zen-omarchy")'
block = (
    "-- >>> zen-omarchy >>>\n"
    + require_line
    + "\n-- <<< zen-omarchy <<<\n"
)

if require_line not in text:
    anchor = 'require("default.hypr.toggles")'
    if anchor in text:
        text = text.replace(anchor, block + anchor, 1)
    else:
        if text and not text.endswith("\n"):
            text += "\n"
        text += "\n" + block
    open(path, "w", encoding="utf-8").write(text)
PY
  if [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]] && command -v omarchy-restart-hyprctl >/dev/null; then
    omarchy-restart-hyprctl || true
  fi
else
  echo "  No ~/.config/hypr/hyprland.lua found." >&2
  echo "  Add require(\"hypr.zen-omarchy\") before require(\"default.hypr.toggles\")." >&2
fi

say "Installing icon and desktop entry (keeps zen.desktop id for external links)"
install -Dm644 "$REPO/share/zen-omarchy.svg" \
  "$HOME/.local/share/icons/hicolor/scalable/apps/zen-omarchy.svg"
exec_path="$HOME/.local/bin/zen-omarchy"
sed "s|@EXEC@|$exec_path|g" "$REPO/share/zen.desktop.in" \
  > "$tmp/zen.desktop"
install -Dm644 "$tmp/zen.desktop" "$HOME/.local/share/applications/zen.desktop"
command -v update-desktop-database >/dev/null && \
  update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true

say "Linking profile userChrome.css / userContent.css to the Omarchy theme output"
state_dir="$HOME/.local/state/omarchy/current/theme"
shopt -s nullglob
for profile in "$HOME"/.config/zen/*/; do
  [[ -f "${profile}prefs.js" || -f "${profile}user.js" ]] || continue
  mkdir -p "${profile}chrome"
  for pair in "userChrome.css:zen-userchrome.css" "userContent.css:zen-usercontent.css"; do
    css="${profile}chrome/${pair%%:*}"
    target="$state_dir/${pair##*:}"
    if [[ -f "$css" && ! -L "$css" ]]; then
      mv "$css" "${css}.pre-omarchy"
    fi
    ln -sfn "$target" "$css"
  done
  # The watcher and dialogs live in browser/omni.ja. Firefox caches packaged
  # chrome scripts in startupCache and can reuse an older copy after the runtime
  # is rebuilt, so clear it here; Firefox rebuilds it on the next launch.
  rm -rf "${profile}startupCache"
  echo "  ${profile%/}"
done

say "Rendering active Omarchy theme"
"$HOME/.local/bin/zen-omarchy-theme"

cat <<EOF

Zen Omarchy installed.
  runtime   $FORK
  launcher  $HOME/.local/bin/zen-omarchy
  theme     $HOME/.config/omarchy/themed/zen-userchrome.css.tpl
  hook      $HOME/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme
  hyprland  $HOME/.config/hypr/zen-omarchy.lua
  watcher   built into the fork runtime (live themes, text size, Hyprland tokens)

Keyboard: Ctrl+L command palette · Ctrl+T new tab · Ctrl+W close tab
Restart Zen once to switch from the old binary to this fork runtime.
EOF
