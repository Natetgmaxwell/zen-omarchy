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
  "$tmp/chrome/browser/content/browser" \
  "$tmp/actors"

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
    '\n  <script src="chrome://browser/content/omarchy-first-run.js"></script>',
    '\n  <script src="chrome://browser/content/omarchy-widevine.js"></script>',
]
if any(tag not in text for tag in tags):
    if needle not in text:
        raise SystemExit("patch-runtime: browser.xhtml script anchor not found")
    text = text.replace(needle, needle + "".join(tag for tag in tags if tag not in text), 1)
    open(path, "w", encoding="utf-8").write(text)
PY
for script in omarchy-theme.js omarchy-shortcuts.js omarchy-first-run.js omarchy-widevine.js; do
  install -Dm644 "$src/$script" "$tmp/chrome/browser/content/browser/$script"
done
install -Dm644 "$src/omarchy-dialog.css" \
  "$tmp/chrome/browser/content/browser/omarchy-dialog.css"

# Window actor: themes browser-owned documents that Gecko loads in content
# processes (new tab, reader mode, error screens and the PDF viewer).
install -Dm644 "$src/zen-omarchy-theme-parent.sys.mjs" \
  "$tmp/actors/ZenOmarchyThemeParent.sys.mjs"
install -Dm644 "$src/zen-omarchy-theme-child.sys.mjs" \
  "$tmp/actors/ZenOmarchyThemeChild.sys.mjs"

(
  cd "$tmp"
  zip -q -r "$jar" \
    defaults/preferences/firefox.js \
    localization/en-US/branding/brand.ftl \
    chrome/browser/content/browser/browser.xhtml \
    chrome/browser/content/browser/omarchy-theme.js \
    chrome/browser/content/browser/omarchy-shortcuts.js \
    chrome/browser/content/browser/omarchy-first-run.js \
    chrome/browser/content/browser/omarchy-widevine.js \
    chrome/browser/content/browser/omarchy-dialog.css \
    actors/ZenOmarchyThemeParent.sys.mjs \
    actors/ZenOmarchyThemeChild.sys.mjs
)

# Alert/confirm/prompt buttons live in the XUL dialog's shadow tree, where an
# agent sheet cannot cross with ::part(); link an author stylesheet into the
# common dialog document instead.
mkdir -p "$tmp/toolkit/chrome/toolkit/content/global"
unzip -p "$runtime/omni.ja" chrome/toolkit/content/global/commonDialog.xhtml \
  > "$tmp/toolkit/chrome/toolkit/content/global/commonDialog.xhtml"
python3 - "$tmp/toolkit/chrome/toolkit/content/global/commonDialog.xhtml" <<'PY'
import sys

path = sys.argv[1]
text = open(path, encoding="utf-8").read()
link = '<html:link rel="stylesheet" href="chrome://browser/content/omarchy-dialog.css" />'
if "omarchy-dialog.css" not in text:
    needle = "</linkset>"
    if needle not in text:
        raise SystemExit("patch-runtime: commonDialog.xhtml linkset anchor not found")
    text = text.replace(needle, link + "\n      " + needle, 1)
    open(path, "w", encoding="utf-8").write(text)
PY
(
  cd "$tmp/toolkit"
  zip -q -r "$runtime/omni.ja" \
    chrome/toolkit/content/global/commonDialog.xhtml
)


# Add "Install as Omarchy Web App" and "Manage Omarchy Web Apps" to Zen's
# command palette.
python3 "$src/patch-command-palette.py" "$runtime/browser/omni.ja"

# External Taskbar Tab launchers (zen-omarchy-webapp) write the shared profile
# registry while the browser may already be running. Firefox loads that registry
# only once at startup, so let the -taskbar-tab handler reload it before
# deciding that the requested ID is missing and creating a random-ID tab.
python3 "$src/patch-taskbar-tabs.py" "$runtime/omni.ja"
