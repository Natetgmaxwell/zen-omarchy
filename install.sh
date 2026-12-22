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

# Fork defaults and branding live inside browser/omni.ja's firefox.js/brand.ftl,
# so they are true fork defaults rather than a profile hack.
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/defaults/preferences" "$tmp/localization/en-US/branding"
unzip -p "$FORK/browser/omni.ja" defaults/preferences/firefox.js \
  > "$tmp/defaults/preferences/firefox.js"
cat "$REPO/share/firefox-omarchy-prefs.js" >> "$tmp/defaults/preferences/firefox.js"
cp "$REPO/share/brand.ftl" "$tmp/localization/en-US/branding/brand.ftl"
( cd "$tmp" && zip -q -r "$FORK/browser/omni.ja" \
    defaults/preferences/firefox.js \
    localization/en-US/branding/brand.ftl )

say "Installing launcher, theme engine, template and live hook"
install -Dm755 "$REPO/bin/zen-omarchy" "$HOME/.local/bin/zen-omarchy"
install -Dm755 "$REPO/bin/zen-omarchy-theme" "$HOME/.local/bin/zen-omarchy-theme"
install -Dm644 "$REPO/share/zen-userchrome.css.tpl" "$HOME/.config/omarchy/themed/zen-userchrome.css.tpl"
install -Dm644 "$REPO/share/zen-usercontent.css.tpl" "$HOME/.config/omarchy/themed/zen-usercontent.css.tpl"
install -Dm755 "$REPO/share/zen-reload" "$HOME/.config/omarchy/hooks/theme-set.d/zen-reload"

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
  echo "  ${profile%/}"
done

say "Rendering active Omarchy theme and pushing live if Zen is running"
"$HOME/.local/bin/zen-omarchy-theme"
"$HOME/.config/omarchy/hooks/theme-set.d/zen-reload" || true

cat <<EOF

Zen Omarchy installed.
  runtime   $FORK
  launcher  $HOME/.local/bin/zen-omarchy
  theme     $HOME/.config/omarchy/themed/zen-userchrome.css.tpl
  hook      $HOME/.config/omarchy/hooks/theme-set.d/zen-reload

Keyboard: Ctrl+L command palette · Ctrl+T new tab · Ctrl+W close tab
Restart Zen once to switch from the old binary to this fork runtime.
EOF
