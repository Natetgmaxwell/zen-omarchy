# Zen Omarchy

A calm, keyboard-first browser for the Omarchy desktop.

Zen Omarchy is a fork of [Zen Browser](https://zen-browser.app). It keeps Zen's vertical tabs, spaces, and Gecko engine. It changes the browser controls to a simple, flat interface. The interface matches the active Omarchy theme.

![Zen Omarchy with the MDN CSS page open](docs/main.png)

## What is different

- **Command palette.** Press `Ctrl+L` or click the address bar. The command palette opens in the center of the window. The page and the sidebar dim behind it.
- **Keyboard first.** There is no New Tab button. Press `Ctrl+T` to open a new tab. The footer shows a small `CTRL T` hint.
- **Live Omarchy themes.** Zen Omarchy uses the active Omarchy palette for the browser controls and the new tab page. Run `omarchy theme set` to change the theme. Open Zen windows update at once.
- **Normal sign-in.** Zen Omarchy does not start Marionette or WebDriver. Google sign-in and other site checks accept the browser.
- **Omarchy new tab page.** The new tab page shows the Omarchy wordmark on an ink canvas. It also shows two useful key hints: `Ctrl+L` and `Ctrl+Tab`.
- **Pinned tabs.** Pinned tabs show as two-column tiles. Each tile has a 16px icon. If a site has no icon, the tile shows a letter badge.
- **Library rail.** The Library has its own rail with a `LIBRARY` header, compact rows, and a clear active state.
- **Framed page.** Web content sits in a square frame with a 10px gutter and small accent corner marks.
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

Restart Zen one time after installation. The new process uses the fork runtime and the name `Zen Omarchy`. The theme and command palette work before the restart.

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

## Themes

Zen Omarchy does not have its own colors. It reads the active Omarchy theme.

- `share/zen-userchrome.css.tpl` styles the browser controls.
- `share/zen-usercontent.css.tpl` styles the new tab page.
- `bin/zen-omarchy-theme` renders both templates.
- `share/omarchy-theme.js` is built into the fork runtime. It watches the rendered theme CSS and updates open Zen windows.
- `share/zen-omarchy.lua` tags Zen Omarchy windows for Hyprland. `install.sh` copies it to `~/.config/hypr/zen-omarchy.lua` and loads it before Omarchy's toggles.

Run `omarchy theme set` as usual. The browser controls and new tab page change at once. Each window uses the new theme without a restart. Hyprland reloads the theme's window rules too, so the opacity matches the new terminal alpha.

The browser does not use Zen's own acrylic or transparent CSS layers. Hyprland handles all window transparency and blur. This keeps Omarchy's **Appearance → Windows → Window Opacity** modes correct: Opaque makes Zen solid, and Glassy makes it fully glassy.

To change the style, edit the templates. Then run `./install.sh` again.

## Design notes

- All browser text uses one monospace family.
- Spacing uses a 4px base. Labels and captions are 9–10px, body text is 12px, and titles are 13–14px.
- Browser controls have square corners and no CSS blur or shadows. Hyprland adds the window blur that matches the terminal.
- Idle controls use a 4% fill. Hover uses 8%. Selected uses 18%.
- The sidebar is the lifted Omarchy bar surface. The page gutter is the deep background.
- Command palette and menus use a 2px gradient border.
- Missing favicons become monogram badges. They do not show blank squares.
- The new tab page shows the real Omarchy wordmark as a theme-tinted mask.
- Live theme updates use an in-browser file watcher and agent stylesheets for browser controls and the new tab page. Visible windows update at once. Hidden windows sync when shown. The browser never starts a Marionette or WebDriver session, so sign-in checks accept it.

## Files

| Path | Purpose |
| --- | --- |
| `install.sh` | Build the fork runtime and install all files |
| `bin/zen-omarchy` | Start Zen Omarchy |
| `bin/zen-omarchy-theme` | Render the active theme into CSS |
| `share/zen-userchrome.css.tpl` | Browser control styles |
| `share/zen-usercontent.css.tpl` | New tab page styles |
| `share/omarchy-theme.js` | Live theme watcher built into the fork runtime |
| `share/zen-omarchy.lua` | Hyprland transparency and blur integration |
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
