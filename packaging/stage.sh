#!/usr/bin/env bash
# Stage a self-contained omarchy-pkgs package directory from this repository.
# Usage: packaging/stage.sh [output-dir]
set -euo pipefail

REPO="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-/tmp/zen-omarchy-bin}"

rm -rf "$OUT"
mkdir -p "$OUT/.omarchy"

install -m755 "$REPO/bin/zen-omarchy" "$OUT/zen-omarchy"
install -m755 "$REPO/bin/zen-omarchy-theme" "$OUT/zen-omarchy-theme"
install -m755 "$REPO/bin/zen-omarchy-webapp" "$OUT/zen-omarchy-webapp"
install -m644 "$REPO/share/zen-omarchy.lua" "$OUT/zen-omarchy.lua"
install -m644 "$REPO/share/zen-userchrome.css.tpl" "$OUT/zen-userchrome.css.tpl"
install -m644 "$REPO/share/zen-usercontent.css.tpl" "$OUT/zen-usercontent.css.tpl"
install -m644 "$REPO/share/omarchy-theme.js" "$OUT/omarchy-theme.js"
install -m644 "$REPO/share/omarchy-shortcuts.js" "$OUT/omarchy-shortcuts.js"
install -m644 "$REPO/share/omarchy-first-run.js" "$OUT/omarchy-first-run.js"
install -m644 "$REPO/share/omarchy-widevine.js" "$OUT/omarchy-widevine.js"
install -m644 "$REPO/share/omarchy-dialog.css" "$OUT/omarchy-dialog.css"
install -m644 "$REPO/share/zen-omarchy-theme-parent.sys.mjs" "$OUT/zen-omarchy-theme-parent.sys.mjs"
install -m644 "$REPO/share/zen-omarchy-theme-child.sys.mjs" "$OUT/zen-omarchy-theme-child.sys.mjs"
install -m644 "$REPO/share/firefox-omarchy-prefs.js" "$OUT/firefox-omarchy-prefs.js"
install -m644 "$REPO/share/brand.ftl" "$OUT/brand.ftl"
install -m644 "$REPO/share/zen.desktop.in" "$OUT/zen.desktop.in"
install -m644 "$REPO/share/zen-omarchy.svg" "$OUT/zen-omarchy.svg"
install -m644 "$REPO/packaging/policies.json" "$OUT/policies.json"
install -m755 "$REPO/packaging/patch-runtime.sh" "$OUT/patch-runtime.sh"
install -m755 "$REPO/packaging/patch-taskbar-tabs.py" "$OUT/patch-taskbar-tabs.py"
install -m755 "$REPO/packaging/patch-command-palette.py" "$OUT/patch-command-palette.py"

files=(
  zen-omarchy
  zen-omarchy-theme
  zen-omarchy-webapp
  zen-omarchy.lua
  zen-userchrome.css.tpl
  zen-usercontent.css.tpl
  omarchy-theme.js
  omarchy-shortcuts.js
  omarchy-first-run.js
  omarchy-widevine.js
  omarchy-dialog.css
  zen-omarchy-theme-parent.sys.mjs
  zen-omarchy-theme-child.sys.mjs
  firefox-omarchy-prefs.js
  brand.ftl
  zen.desktop.in
  zen-omarchy.svg
  policies.json
  patch-runtime.sh
  patch-taskbar-tabs.py
  patch-command-palette.py
)
sums=""
for file in "${files[@]}"; do
  if [[ -n $sums ]]; then
    sums+=" "
  fi
  sums+="'$(sha256sum "$OUT/$file" | cut -d' ' -f1)'"
done
sed "s|@LOCAL_SUMS@|$sums|" "$REPO/packaging/PKGBUILD.in" > "$OUT/PKGBUILD"

cat > "$OUT/.omarchy/package.json" <<'JSON'
{
  "source": "local",
  "auto_merge": true,
  "release_ring": "fast",
  "upstream": {
    "watch": {
      "github": "zen-browser/desktop",
      "pattern": "(?P<version>[0-9]+(?:\\.[0-9]+)*b?)"
    }
  }
}
JSON

printf 'Staged Zen Omarchy package at %s\n' "$OUT"
