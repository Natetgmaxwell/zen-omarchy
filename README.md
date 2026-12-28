# Zen Omarchy

A calm, keyboard-first browser for the Omarchy desktop.

Zen Omarchy is a fork of [Zen Browser](https://zen-browser.app). It keeps Zen's vertical tabs, spaces, and Gecko engine. It replaces the browser controls with a minimal interface that follows the active Omarchy desktop.

![Zen Omarchy with the MDN CSS page open](docs/main.png)

## What is different

- **Command palette.** Press `Ctrl+L` or click the address bar. The command palette opens in the center of the window. The page and the sidebar dim behind it.
- **Keyboard first.** There is no New Tab button. Press `Ctrl+T` to open a new tab. The footer shows a small `CTRL T` hint.
- **Live Omarchy themes.** Zen Omarchy uses the active Omarchy palette, fonts, spacing, control states, and surfaces. Run `omarchy theme set` to change the theme. All open Zen windows update at once.
- **Live desktop geometry.** The browser follows Hyprland's `decoration:rounding` and `general:gaps_out`. The corners and the page frame update when Hyprland reloads its configuration.
- **Live text size.** The browser follows `omarchy display text size` and `~/.config/omarchy/shell.toml`. Text and controls scale with the Omarchy shell.
- **Normal sign-in.** Zen Omarchy does not start Marionette or WebDriver. Google sign-in and other site checks accept the browser.
- **Omarchy new tab page.** The new tab page shows the Omarchy wordmark on an ink canvas. It also shows two useful key hints: `Ctrl+L` and `Ctrl+Tab`.
- **Pinned tabs.** Pinned tabs show as two-column tiles. Each tile has a 16px icon. If a site has no icon, the tile shows a letter badge.
- **Library rail.** The Library has its own rail with a `LIBRARY` header, compact rows, and a clear active state.
- **Framed page.** Web content sits in a rounded frame with a gutter that follows the active Hyprland gap setting. Small accent corner marks show the page bounds.
- **Pure-page web apps.** Firefox Taskbar Tabs (Web Apps) are enabled by default. Their windows hide the sidebar, toolbar, gutter, and frame, so an installed web app is just its page in its own window.
- **Native Omarchy window treatment.** On Hyprland, Zen Omarchy marks its main windows and web-app windows as Omarchy transparent windows. They get the same blur and focus opacity as the terminal. The opacity follows the active theme's terminal alpha when the theme sets one. Omarchy's **Opaque Windows** and **Glassy Windows** modes still override it.
- **No page changes.** Zen Omarchy styles the browser only. Web pages keep their own colors, fonts, and layout.

| New tab page | Library rail |
| --- | --- |
| ![New tab page with the Omarchy wordmark](docs/newtab.png) | ![Library rail with grouped history rows](docs/library.png) |

## Requirements

- Omarchy on Arch Linux.
- Zen Browser installed at `/opt/zen-browser-bin`.
- `python3`, `zip`, `unzip`, and `omarchy-theme-color`.

You do not need root access. The installer copies Zen to `~/.local/opt/zen-omarchy`. It does not change `/opt/zen-browser-bin`.

## Install

```bash
git clone https://github.com/Natetgmaxwell/zen-omarchy.git
cd zen-omarchy
./install.sh
```

Close Zen before you run `./install.sh`. Restart Zen one time after installation. The new process uses the fork runtime and the name `Zen Omarchy`. The theme and command palette work before the restart.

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

The command palette searches the web, opens URLs, and switches tabs. It has no Quick Actions. Use `Ctrl+T` to open a new tab.

The address bar keeps Zen's page actions on the right side. These include copy link, reader view, translate, and bookmark.

## Themes and desktop tokens

Zen Omarchy does not have its own colors. It reads the active Omarchy theme and the Omarchy shell settings.

- `share/zen-userchrome.css.tpl` styles the browser controls.
- `share/zen-usercontent.css.tpl` styles the new tab page.
- `bin/zen-omarchy-theme` renders both templates from the active Omarchy theme, the merged `shell.toml`, and live Hyprland options.
- `share/theme-set.d/zen-omarchy-theme` is an Omarchy `theme-set` hook. It finalizes the browser CSS after `omarchy theme set` swaps in the new theme.
- `share/omarchy-theme.js` is built into the fork runtime. It watches theme inputs and rendered CSS, runs the renderer when inputs change, and updates open Zen windows.
- `share/zen-omarchy.lua` tags Zen Omarchy windows for Hyprland. It also renders the theme again when Hyprland starts or reloads its configuration. `install.sh` copies it to `~/.config/hypr/zen-omarchy.lua` and loads it before Omarchy's toggles.

Run `omarchy theme set` as usual. The browser controls and new tab page change at once. Each visible window uses the new theme without a restart. Hidden windows sync when you show them.

To change the text size, run `omarchy display text size <size>` or edit `~/.config/omarchy/shell.toml`. The browser updates when you save the file. The browser uses the same `shell.toml` merge order as the Omarchy shell: the active theme first, then your `~/.config/omarchy/shell.toml`.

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

The browser does not use Zen's own acrylic or transparent CSS layers. Hyprland handles all window transparency and blur. This keeps Omarchy's **Appearance → Windows → Window Opacity** modes correct: Opaque makes Zen solid, and Glassy makes it fully glassy.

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
| `install.sh` | Build the fork runtime and install all files |
| `bin/zen-omarchy` | Start Zen Omarchy |
| `bin/zen-omarchy-theme` | Render the active theme and shell tokens into CSS |
| `share/zen-userchrome.css.tpl` | Browser control styles |
| `share/zen-usercontent.css.tpl` | New tab page styles |
| `share/theme-set.d/zen-omarchy-theme` | Omarchy `theme-set` hook |
| `share/omarchy-theme.js` | Live theme and text-size watcher built into the fork runtime |
| `share/zen-omarchy.lua` | Hyprland transparency and reload integration |
| `share/firefox-omarchy-prefs.js` | Fork default settings |
| `share/brand.ftl` | Fork name and branding |
| `share/zen.desktop.in` | Desktop entry template |
| `share/zen-omarchy.svg` | App icon |
| `docs/` | Screenshots |

## Remove

Run these commands to remove Zen Omarchy. Your Zen profile and tabs stay.

```bash
rm -rf ~/.local/opt/zen-omarchy
rm -f ~/.local/bin/zen-omarchy ~/.local/bin/zen-omarchy-theme
rm -f ~/.config/omarchy/themed/zen-userchrome.css.tpl
rm -f ~/.config/omarchy/themed/zen-usercontent.css.tpl
rm -f ~/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme
rm -f ~/.local/share/applications/zen.desktop
rm -f ~/.local/share/icons/hicolor/scalable/apps/zen-omarchy.svg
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
