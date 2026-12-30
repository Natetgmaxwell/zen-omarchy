# Zen Omarchy

**Your desktop already knows what it should look like. Now your browser does too.**

Zen Omarchy is a keyboard-first fork of [Zen Browser](https://zen-browser.app) for the Omarchy desktop. It keeps Zen's vertical tabs, spaces, and Gecko engine. It drops the idea that a browser needs a color scheme of its own.

It wears the theme you already use. Change the Omarchy theme and every open Zen Omarchy window changes with it. Not on the next launch. Not after you hunt for a matching browser theme. Now.

![Zen Omarchy switching live between Tokyo Night, Gruvbox, and Catppuccin Latte](docs/theme-switcher.gif)

*One open window, three Omarchy themes: Tokyo Night → Gruvbox → Catppuccin Latte. No restart.*

## Install in one command

```bash
curl -fsSL https://raw.githubusercontent.com/Natetgmaxwell/zen-omarchy/master/install.sh | bash
```

That is the whole install. The script downloads the fork, installs the base Zen Browser package if it is missing, builds Zen Omarchy in `~/.local/opt/zen-omarchy`, and connects it to your active Omarchy theme and Hyprland configuration. Your Zen profile and tabs stay where they are. Restart Zen once when the script finishes.

Only the base `zen-browser-bin` package needs `sudo`, and only if Zen Browser is not already installed. The fork itself lives entirely in your home directory.

If you already have this repository, run:

```bash
./install.sh
```

Close Zen before you run the installer. After the one-time restart, the new process uses the fork runtime and the name **Zen Omarchy**.

## One theme. Every surface follows it.

Most browsers let you choose a theme. Zen Omarchy reads the theme your desktop is already using.

It reads the active Omarchy palette, the merged Omarchy shell tokens from `shell.toml`, and Hyprland's live corner radius and gaps. It turns them into the browser's own styles. There is no Zen color palette to keep in sync. There is no browser theme to install after every desktop change.

![Theme pipeline from Omarchy colors, shell tokens, and Hyprland geometry to every open Zen Omarchy window](docs/theme-flow.svg)

*The renderer merges theme colors, shell tokens, and Hyprland geometry into CSS. A watcher inside the browser applies it live.*

Run `omarchy theme set`. Every open Zen Omarchy window changes at once. The sidebar takes your Omarchy bar surface. Panels take your popup tokens. Menus take your menu tokens. The command palette takes your launcher tokens. Controls take your normal, hover, focus, selected, and pressed states. The new tab page takes your palette and your Omarchy wordmark.

| Change this in Omarchy | Watch this change in Zen Omarchy |
| --- | --- |
| `omarchy theme set <theme>` | Palette, sidebar, menus, panels, controls, command palette, and new tab page update in every open window |
| `omarchy display text size <size>` or `~/.config/omarchy/shell.toml` | Text, controls, spacing, and popup layout scale with the Omarchy shell |
| `decoration:rounding` in Hyprland | Browser controls, frames, menus, and panels change corner radius |
| `general:gaps_out` in Hyprland | The page gutter and rounded page frame resize |
| A theme's terminal alpha or Omarchy's window opacity mode | Zen Omarchy windows use the same native Hyprland blur and opacity treatment as the terminal |
| `omarchy theme set` while Zen is already open | Open windows restyle in place; hidden windows catch up when shown |

The browser does not use Zen's own acrylic or transparent CSS layers. Hyprland handles window transparency and blur. That keeps Omarchy's **Appearance → Windows → Window Opacity** modes correct: **Opaque** makes Zen Omarchy solid, and **Glassy** makes it fully glassy.

### Pick a palette. Keep the layout.

| Tokyo Night | Gruvbox | Catppuccin Latte |
| --- | --- | --- |
| [![Zen Omarchy new tab with Tokyo Night](docs/theme-tokyo-night.png)](docs/theme-tokyo-night.png) | [![Zen Omarchy new tab with Gruvbox](docs/theme-gruvbox.png)](docs/theme-gruvbox.png) | [![Zen Omarchy new tab with Catppuccin Latte](docs/theme-catppuccin-latte.png)](docs/theme-catppuccin-latte.png) |

*Same browser, same layout, three Omarchy themes. Select an image to open it at full size.*

## What Zen Omarchy adds to Zen

![Zen Omarchy with the MDN CSS page open](docs/main.png)

*Pinned tabs, the framed page, and the Omarchy sidebar on the MDN CSS page.*

- **Command palette.** Press `Ctrl+L` or click the address bar. The palette opens in the center of the window. The page and sidebar dim behind it.
- **Keyboard first.** There is no New Tab button. Press `Ctrl+T`. The footer shows a small `CTRL T` hint.
- **Live desktop geometry.** Corners and the page frame follow Hyprland's `decoration:rounding` and `general:gaps_out`. They update when Hyprland reloads its configuration.
- **Live text size.** Text and controls follow `omarchy display text size` and `~/.config/omarchy/shell.toml`.
- **Framed page.** Web content sits in a rounded frame with a gutter from the active Hyprland gap setting. Small accent marks show the page bounds.
- **Pinned tabs.** Pinned tabs show as two-column tiles with a 16px icon. If a site has no icon, the tile shows a letter badge.
- **Library rail.** The Library has its own rail with a `LIBRARY` header, compact rows, and a clear active state.
- **Omarchy new tab page.** The new tab page shows the Omarchy wordmark on an ink canvas. It also shows two useful key hints: `Ctrl+L` and `Ctrl+Tab`.
- **Pure-page web apps.** Firefox Taskbar Tabs (Web Apps) are enabled by default. Their windows hide the sidebar, toolbar, gutter, and frame, so an installed web app is only its page in its own window.
- **Omarchy web apps.** When Zen Omarchy is the default browser, `omarchy-launch-webapp` calls `zen-omarchy-webapp`. It reads the app name and icon from the desktop entry, writes a stable Taskbar Tab to every profile, focuses an existing window, or opens a new one. The window class follows Chromium's `chrome-<host>_<path>-Default` format, so desktop entries, the dock, notifications, and Hyprland rules work unchanged.
- **Native Omarchy shortcuts.** `Alt+Shift+L` copies the current URL to the system clipboard and sends an Omarchy notification. `Alt+Shift+D` sends the current http(s) URL to Omarchy's yt-dlp download worker. Zen's Library toggle moves to `Alt+Shift+B`.
- **DRM video.** When Omarchy provides the `widevine` package (Apple Silicon includes it), the launcher adds its system Widevine CDM to `MOZ_GMP_PATH`.
- **Normal sign-in.** Zen Omarchy does not start Marionette or WebDriver. Google sign-in and other site checks accept the browser.
- **No page changes.** Zen Omarchy styles the browser only. Web pages keep their own colors, fonts, and layout.
- **No profile setup.** The fork loads its controls and new tab styles as agent sheets inside the browser. It does not edit `userChrome.css`, `userContent.css`, or profile settings.

| Command palette | Library rail |
| --- | --- |
| [![Command palette floating over the MDN CSS page](docs/palette.png)](docs/palette.png) | [![Library rail with grouped history rows](docs/library.png)](docs/library.png) |

*The command palette uses the Omarchy launcher tokens. The Library rail keeps spaces and history compact.*

## Requirements

- Omarchy on Arch Linux.
- `python3`, `zip`, `unzip`, and `omarchy-theme-color` for the home-directory install.
- Zen Browser at `/opt/zen-browser-bin` (or set `ZEN_SOURCE`). The one-command installer installs the base `zen-browser-bin` package if it is missing.

For the system package path, use the `zen-omarchy-bin` package from the Omarchy package repository. New Omarchy installs include it as the default browser.

## Other install paths

### Omarchy package

This is the clean system install when Zen Omarchy ships with Omarchy. It removes the manual install and update commands.

`packaging/stage.sh` creates a self-contained package directory for `zen-omarchy-bin`. The package builds the fork from the upstream Zen release at build time. It installs the patched runtime in `/opt/zen-omarchy`, the launchers and `zen-omarchy-webapp` in `/usr/bin`, the theme resources in `/usr/share/zen-omarchy`, and the desktop entry as `zen.desktop`. A staged copy lives under `pkgbuilds/zen-omarchy-bin` in `omarchy-pkgs`.

Install, select, and update it with normal Omarchy commands:

```bash
omarchy install browser zen
omarchy default browser zen
omarchy update
```

The package does not write to `~/.config/zen`, `~/.local/bin`, or `~/.config/omarchy`. The browser loads its own styles and theme tokens. Updates come from `pacman` and apply on the next Zen Omarchy launch.

To build the package locally for testing:

```bash
packaging/stage.sh /tmp/zen-omarchy-bin
cd /tmp/zen-omarchy-bin
makepkg -s
```

`docs/omarchy-integration.md` lists the matching changes in the Omarchy and `omarchy-pkgs` repositories, including default-browser setup, web app integration, the live theme hook, lifecycle handling, and tests.

### Developer install

For work on this repository:

```bash
git clone https://github.com/Natetgmaxwell/zen-omarchy.git
cd zen-omarchy
./install.sh
```

To update, pull the repository and run `./install.sh` again.

## Use

| Keys | Action |
| --- | --- |
| `Ctrl+L` | Open the command palette |
| `Ctrl+T` | Open a new tab |
| `Ctrl+W` | Close the tab |
| `Ctrl+Shift+T` | Reopen the closed tab |
| `Ctrl+Tab` | Go to a recent tab |
| `Ctrl+R` or `F5` | Reload the page |
| `Alt+Left` or `Alt+Right` | Go back or forward |
| `Ctrl+Shift+P` | Open a private window |
| `Alt+Shift+L` | Copy the current URL |
| `Alt+Shift+D` | Download the current video |
| `Alt+Shift+B` | Toggle the Library |

The command palette searches the web, opens URLs, and switches tabs. It has no Quick Actions. Use `Ctrl+T` to open a new tab.

## Web apps and Omarchy shortcuts

Omarchy's `omarchy-launch-webapp` calls `zen-omarchy-webapp` when Zen Omarchy is the default browser. The helper:

- Finds the app name and icon from the matching desktop entry. It matches the URL in `Exec=` first, or `StartupWMClass=` for bundled apps such as HEY, Zoom, Game Vibes, and Theme Studio.
- Writes a stable Taskbar Tab entry to every Zen profile and copies the icon to the profile.
- Focuses the existing Hyprland window when its Chromium-style class is already open.
- Runs `zen-omarchy -taskbar-tab <id> -new-window <url> -container 0` when it needs a new window.

The runtime reloads the Taskbar Tab registry when it is already running, so a new Omarchy web app opens with its own ID and class instead of creating a random duplicate. Chromium-only flags such as `--user-data-dir` and `--ignore-certificate-errors` are not used by Zen Omarchy.

`share/omarchy-shortcuts.js` adds the native Omarchy keys. Copy URL uses `nsIClipboardHelper` and calls `omarchy-notification-send`. Download Video calls `omarchy-chromium-ytdlp-host --download` for the current http(s) page. The same script moves Zen's Library toggle from `Alt+Shift+L` to `Alt+Shift+B`.

The address bar keeps Zen's page actions on the right side. These include copy link, reader view, translate, and bookmark.

## Themes and desktop tokens

Zen Omarchy does not have its own colors. It reads the active Omarchy theme and the Omarchy shell settings.

- `share/zen-userchrome.css.tpl` styles the browser controls.
- `share/zen-usercontent.css.tpl` styles the new tab page.
- `bin/zen-omarchy-theme` renders both templates from the active Omarchy theme, the merged `shell.toml`, and live Hyprland options.
- `share/theme-set.d/zen-omarchy-theme` is an Omarchy `theme-set` hook for developer installs. It finalizes the browser CSS after `omarchy theme set` swaps in the new theme.
- The package path uses `omarchy-theme-set-zen` from Omarchy's theme command, which runs `zen-omarchy-theme` on each theme switch.
- `share/omarchy-theme.js` is built into the fork runtime. It watches theme inputs and rendered CSS, runs the renderer when inputs change, and updates open Zen windows.
- `share/zen-omarchy.lua` tags Zen Omarchy windows for Hyprland. It also renders the theme again when Hyprland starts or reloads its configuration. `install.sh` copies it to `~/.config/hypr/zen-omarchy.lua` and loads it before Omarchy's toggles.

The renderer looks for its templates in this order:

1. `~/.config/omarchy/themed/` (user override)
2. `/usr/share/zen-omarchy/` (package)
3. `/usr/share/omarchy/default/themed/` (if Omarchy ships them)

Run `omarchy theme set` as usual. The browser controls and new tab page change at once. Each visible window uses the new theme without a restart. Hidden windows sync when you show them.

To change the text size, run `omarchy display text size <size>` or edit `~/.config/omarchy/shell.toml`. The browser updates when you save the file. It uses the same `shell.toml` merge order as the Omarchy shell: the active theme first, then your `~/.config/omarchy/shell.toml`.

The browser reads these Omarchy shell tokens:

- `[font]` for the type scale and per-token overrides.
- `[spacing]` for spacing, control sizes, and popup layout.
- `[controls]` for normal, hover, focus, selected, pressed, and selection states.
- `[bar]` for the sidebar and toolbar surfaces.
- `[popups]` for panels and cards.
- `[menu]` for menus, menu rows, and folder popups.
- `[launcher]` for the command palette.
- `[tooltip]` for tooltips and the link status chip.

Corner radius and page gaps come from live Hyprland options. When Hyprland is not available, the browser uses sharp corners and the standard Omarchy panel gap.

To change the style, edit the templates. Then run `./install.sh` again.

## Design notes

- All browser text uses the same monospace family as the Omarchy shell.
- Type sizes, spacing, control sizes, corner radii, and borders come from `shell.toml` and Hyprland. The browser does not use fixed style values.
- Small elements use `min(4px, radius)`. Menus, panels, controls, and page frames use the full Hyprland radius.
- Browser controls use the Omarchy `[controls]` state colors, fills, borders, and widths. Menus use `[menu]`. The command palette uses `[launcher]`. Panels use `[popups]`. Tooltips use `[tooltip]`. Surfaces use the theme border paint when the theme defines one.
- The sidebar is the Omarchy bar surface. The page gutter is the deep background.
- Missing favicons become monogram badges. They do not show blank squares.
- The new tab page shows the real Omarchy wordmark as a theme-tinted mask.
- Live updates use an in-browser file watcher and agent stylesheets for browser controls and the new tab page. The browser never starts a Marionette or WebDriver session, so sign-in checks accept it.

## Files

| Path | Purpose |
| --- | --- |
| `install.sh` | Download, build, and install the fork runtime and integrations |
| `bin/zen-omarchy` | Start Zen Omarchy |
| `bin/zen-omarchy-theme` | Render the active theme and shell tokens into CSS |
| `bin/zen-omarchy-webapp` | Open an Omarchy web app as a Zen Taskbar Tab window |
| `share/zen-userchrome.css.tpl` | Browser control styles |
| `share/zen-usercontent.css.tpl` | New tab page styles |
| `share/theme-set.d/zen-omarchy-theme` | Omarchy `theme-set` hook |
| `share/omarchy-theme.js` | Live theme and text-size watcher built into the fork runtime |
| `share/omarchy-shortcuts.js` | Native Copy URL and Download Video keys |
| `share/zen-omarchy.lua` | Hyprland transparency and reload integration |
| `share/firefox-omarchy-prefs.js` | Fork default settings |
| `share/brand.ftl` | Fork name and branding |
| `share/zen.desktop.in` | Desktop entry template |
| `share/zen-omarchy.svg` | App icon |
| `packaging/` | `omarchy-pkgs` package recipe, staging script, and build-time runtime patches |
| `docs/` | Screenshots and integration notes |

## Remove

For a package install, remove the package:

```bash
omarchy remove browser zen
```

For a home-directory install, run these commands. Your Zen profile and tabs stay.

```bash
rm -rf ~/.local/opt/zen-omarchy
rm -f ~/.local/bin/zen-omarchy ~/.local/bin/zen-omarchy-theme ~/.local/bin/zen-omarchy-webapp
rm -f ~/.config/omarchy/themed/zen-userchrome.css.tpl
rm -f ~/.config/omarchy/themed/zen-usercontent.css.tpl
rm -f ~/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme
rm -f ~/.local/share/applications/zen.desktop
rm -f ~/.local/share/icons/hicolor/scalable/apps/zen-omarchy.svg
rm -f ~/.local/state/omarchy/current/theme/zen-userchrome.css
rm -f ~/.local/state/omarchy/current/theme/zen-usercontent.css
```

Also remove the Hyprland module and its loader line. Then reload Hyprland:

```bash
rm -f ~/.config/hypr/zen-omarchy.lua
sed -i '/-- >>> zen-omarchy >>>/,/-- <<< zen-omarchy <<</d' ~/.config/hypr/hyprland.lua
omarchy-restart-hyprctl
```

## License

Zen Omarchy uses the Mozilla Public License 2.0. See [LICENSE](LICENSE).

Zen Browser is a separate project by the Zen OSS Team.
