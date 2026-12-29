#!/usr/bin/env bash
# Build-time patch: apply Zen Omarchy's browser changes to an extracted Zen runtime.
set -euo pipefail

runtime="$1"
src="$2"

python3 - "$runtime/application.ini" <<'PY'
import sys

path = sys.argv[1]
text = open(path, encoding="utf-8").read()
text = text.replace("Name=Zen\n", "Name=Zen Omarchy\n")
text = text.replace("Vendor=Mozilla\n", "Vendor=Omarchy\n")
open(path, "w", encoding="utf-8").write(text)
PY

install -Dm644 "$src/policies.json" "$runtime/distribution/policies.json"

jar="$runtime/browser/omni.ja"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/defaults/preferences" \
  "$tmp/localization/en-US/branding" \
  "$tmp/chrome/browser/content/browser"

unzip -p "$jar" defaults/preferences/firefox.js \
  > "$tmp/defaults/preferences/firefox.js"
cat "$src/firefox-omarchy-prefs.js" >> "$tmp/defaults/preferences/firefox.js"
install -Dm644 "$src/brand.ftl" "$tmp/localization/en-US/branding/brand.ftl"
unzip -p "$jar" chrome/browser/content/browser/browser.xhtml \
  > "$tmp/chrome/browser/content/browser/browser.xhtml"
python3 - "$tmp/chrome/browser/content/browser/browser.xhtml" <<'PY'
import sys

path = sys.argv[1]
text = open(path, encoding="utf-8").read()
needle = '<script src="chrome://browser/content/global-scripts.js"></script>'
tags = [
    '\n  <script src="chrome://browser/content/omarchy-theme.js"></script>',
    '\n  <script src="chrome://browser/content/omarchy-shortcuts.js"></script>',
]
if any(tag not in text for tag in tags):
    if needle not in text:
        raise SystemExit("patch-runtime: browser.xhtml script anchor not found")
    text = text.replace(needle, needle + "".join(tag for tag in tags if tag not in text), 1)
    open(path, "w", encoding="utf-8").write(text)
PY
install -Dm644 "$src/omarchy-theme.js" \
  "$tmp/chrome/browser/content/browser/omarchy-theme.js"
install -Dm644 "$src/omarchy-shortcuts.js" \
  "$tmp/chrome/browser/content/browser/omarchy-shortcuts.js"

(
  cd "$tmp"
  zip -q -r "$jar" \
    defaults/preferences/firefox.js \
    localization/en-US/branding/brand.ftl \
    chrome/browser/content/browser/browser.xhtml \
    chrome/browser/content/browser/omarchy-theme.js \
    chrome/browser/content/browser/omarchy-shortcuts.js
)


# External Taskbar Tab launchers (zen-omarchy-webapp) write the shared profile
# registry while the browser may already be running. Firefox loads that registry
# only once at startup, so let the -taskbar-tab handler reload it before
# deciding that the requested ID is missing and creating a random-ID tab.
python3 "$src/patch-taskbar-tabs.py" "$runtime/omni.ja"
