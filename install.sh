#!/usr/bin/env bash
# Zen Omarchy installer — no sudo for the fork; everything lives in $HOME.
set -euo pipefail

if [[ -n ${BASH_SOURCE[0]:-} ]]; then
  REPO="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
else
  REPO=""
fi

# Support `curl -fsSL .../install.sh | bash`: the script has no checkout next
# to it, so fetch the repository tarball and run the real installer from there.
if [[ -z $REPO || ! -f "$REPO/share/zen-userchrome.css.tpl" ]]; then
  for cmd in curl tar; do
    command -v "$cmd" >/dev/null || { echo "missing: $cmd" >&2; exit 1; }
  done
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  ref="${ZEN_OMARCHY_REF:-master}"
  url="${ZEN_OMARCHY_ARCHIVE_URL:-https://github.com/Natetgmaxwell/zen-omarchy/archive/refs/heads/$ref.tar.gz}"
  printf '\n==> Downloading Zen Omarchy (%s)\n' "$ref"
  curl -fsSL "$url" | tar -xz -C "$tmp"
  repo_dir="$(find "$tmp" -mindepth 1 -maxdepth 1 -type d -print -quit)"
  [[ -n $repo_dir ]] || { echo "Zen Omarchy download did not contain a source directory" >&2; exit 1; }
  bash "$repo_dir/install.sh" "$@" < /dev/null
  exit $?
fi

ZEN_SOURCE="${ZEN_SOURCE:-/opt/zen-browser-bin}"
FORK="$HOME/.local/opt/zen-omarchy"
UPDATE=0
for arg in "$@"; do
  case $arg in
    --update|update) UPDATE=1 ;;
    -h|--help)
      cat <<'EOF'
Usage: install.sh [--update]

Builds Zen Omarchy in ~/.local/opt/zen-omarchy and installs its launchers,
theme hook, Hyprland module, and desktop entry. --update keeps profiles and
tabs and swaps the new runtime in only after a successful build.
EOF
      exit 0
      ;;
    *)
      echo "install.sh: unknown option: $arg" >&2
      exit 2
      ;;
  esac
done

for cmd in cp zip unzip python3 install omarchy-theme-color; do
  command -v "$cmd" >/dev/null || { echo "missing: $cmd" >&2; exit 1; }
done

say() { printf '\n==> %s\n' "$*"; }

if [[ ! -x "$ZEN_SOURCE/zen-bin" && $ZEN_SOURCE == /opt/zen-browser-bin ]]; then
  say "Zen Browser is not installed; installing the base zen-browser-bin package"
  if command -v omarchy-pkg-add >/dev/null; then
    omarchy-pkg-add zen-browser-bin
  else
    sudo pacman -S --noconfirm --needed zen-browser-bin
  fi
fi
[[ -x "$ZEN_SOURCE/zen-bin" ]] || { echo "Zen not found at $ZEN_SOURCE" >&2; exit 1; }

# A running browser keeps its executable mapped and may still spawn child
# processes from the runtime directory. Replace it only after every Zen Omarchy
# window is closed so profiles and tabs stay intact.
current_user="$(id -un)"
if pgrep -u "$current_user" -f -- "$FORK/zen-bin" >/dev/null 2>&1; then
  echo "Zen Omarchy is running from $FORK." >&2
  echo "Close its windows, then run the update again. Profiles and tabs are kept." >&2
  exit 1
fi

if (( UPDATE )); then
  say "Updating Zen Omarchy runtime at $FORK (profiles and tabs are kept)"
else
  say "Building Zen Omarchy runtime at $FORK"
fi
mkdir -p "$(dirname "$FORK")"
staged="${FORK}.new"
tmp="$(mktemp -d)"
cleanup() {
  rm -rf "$tmp" "$staged"
}
trap cleanup EXIT
rm -rf "$staged"
cp -a "$ZEN_SOURCE" "$staged"

# Build-time patching is shared with the package recipe so the home install and
# the pacman package stay on the same runtime: fork prefs, branding, policies,
# browser scripts, the web-app command palette actions and Taskbar Tab reload.
mkdir -p "$tmp/src"
cp -a "$REPO/share/." "$tmp/src/"
cp "$REPO/packaging/policies.json" \
  "$REPO/packaging/patch-command-palette.py" \
  "$REPO/packaging/patch-taskbar-tabs.py" "$tmp/src/"
bash "$REPO/packaging/patch-runtime.sh" "$staged" "$tmp/src"

# Swap the finished runtime in place. Keep the previous tree until the swap
# succeeds so a failed copy never leaves Zen Omarchy without a binary.
old="${FORK}.old"
rm -rf "$old"
if [[ -e $FORK ]]; then
  mv "$FORK" "$old"
fi
if ! mv "$staged" "$FORK"; then
  [[ -e $old ]] && mv "$old" "$FORK"
  echo "Could not install the new runtime at $FORK" >&2
  exit 1
fi
rm -rf "$old"

say "Installing launcher, theme engine, templates and live theme watcher"
install -Dm755 "$REPO/bin/zen-omarchy" "$HOME/.local/bin/zen-omarchy"
install -Dm755 "$REPO/bin/zen-omarchy-theme" "$HOME/.local/bin/zen-omarchy-theme"
install -Dm755 "$REPO/bin/zen-omarchy-webapp" "$HOME/.local/bin/zen-omarchy-webapp"
install -Dm755 "$REPO/bin/zen-omarchy-update" "$HOME/.local/bin/zen-omarchy-update"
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
python3 - "$REPO/share/zen.desktop.in" "$tmp/zen.desktop" "$exec_path" <<'DESKTOP'
import sys

source, target, exec_path = sys.argv[1:4]
text = open(source, encoding="utf-8").read()
open(target, "w", encoding="utf-8").write(text.replace("@EXEC@", exec_path))
DESKTOP
install -Dm644 "$tmp/zen.desktop" "$HOME/.local/share/applications/zen.desktop"
command -v update-desktop-database >/dev/null && \
  update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true

say "Clearing profile startup caches (profiles and tabs are not changed)"
shopt -s nullglob
for cache in "$HOME"/.config/zen/*/startupCache; do
  rm -rf "$cache"
done

say "Rendering active Omarchy theme"
"$HOME/.local/bin/zen-omarchy-theme"

cat <<EOF

Zen Omarchy installed.
  runtime   $FORK
  launcher  $HOME/.local/bin/zen-omarchy
  update    $HOME/.local/bin/zen-omarchy-update
  theme     $HOME/.config/omarchy/themed/zen-userchrome.css.tpl
  hook      $HOME/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme
  hyprland  $HOME/.config/hypr/zen-omarchy.lua
  watcher   built into the fork runtime (live themes, text size, Hyprland tokens)

Keyboard: Ctrl+L command palette · Ctrl+T new tab · Ctrl+W close tab
Restart Zen once to switch from the old binary to this fork runtime.
Update later with: zen-omarchy-update   (or run install.sh --update)
EOF
