# Zen Omarchy

**Zen Browser, in your desktop's own colors.**

Zen Omarchy is a keyboard-first fork of [Zen Browser](https://zen-browser.app) for the Omarchy desktop. It keeps Zen's vertical tabs, spaces, and Gecko engine. It drops the idea that a browser needs a color scheme of its own.

It reads the theme your desktop already uses and applies it live: palette, type scale, spacing, control states, menus, and Hyprland geometry. Change the theme and every open Zen Omarchy window follows at once. No restart. No matching browser theme. No profile setup.

![Zen Omarchy switching live between Tokyo Night, Gruvbox, and Catppuccin Latte](docs/theme-switcher.gif)

*One open window, three Omarchy themes: Tokyo Night → Gruvbox → Catppuccin Latte.*

## Install

### Omarchy package (shipping path)

New Omarchy installs ship **Zen Omarchy** as the default browser. On an existing Omarchy install with the package:

```bash
omarchy install browser zen
omarchy default browser zen
```

Update it with normal Omarchy updates:

```bash
omarchy update
```

The `zen-omarchy-bin` package installs the patched browser in `/opt/zen-omarchy`, keeps Omarchy's `zen.desktop` ID, and updates through `pacman`. The package itself writes nothing to your home directory. Your existing `~/.config/zen` profiles, tabs, logins, and bookmarks carry over.

If your Omarchy repository does not offer the package yet, use the one-command install below.

### Try it now (one command)

```bash
curl -fsSL https://raw.githubusercontent.com/Natetgmaxwell/zen-omarchy/master/install.sh | bash
```

The script downloads this fork, installs the base `zen-browser-bin` package if needed, builds Zen Omarchy in `~/.local/opt/zen-omarchy`, and connects it to your active Omarchy theme and Hyprland configuration. Close Zen first. Restart it once when the script finishes.

Only the base `zen-browser-bin` package may need `sudo`, and only if it is missing. The fork itself lives in your home directory.

Requirements: Omarchy on Arch Linux, plus `python3`, `zip`, `unzip`, and `omarchy-theme-color`. To use a Zen build at another path, set `ZEN_SOURCE`.

### From this repository

```bash
git clone https://github.com/Natetgmaxwell/zen-omarchy.git
cd zen-omarchy
./install.sh
```

Update a home install without touching profiles or tabs:

```bash
./install.sh --update
# or, after the first install
zen-omarchy-update
```

The updater stages the new runtime beside the old one and swaps it only after the build succeeds. It refuses while Zen Omarchy is running so open windows never keep an old binary mapped. Package installs use `omarchy update`; `zen-omarchy-update` says so if it finds the package.

### Remove

```bash
# Package install
omarchy remove browser zen
```

For a home install, remove the runtime, launchers, templates, hook, desktop entry, icon, and rendered CSS, then reload Hyprland:

```bash
rm -rf ~/.local/opt/zen-omarchy
rm -f ~/.local/bin/zen-omarchy ~/.local/bin/zen-omarchy-theme ~/.local/bin/zen-omarchy-webapp ~/.local/bin/zen-omarchy-update
rm -f ~/.config/omarchy/themed/zen-userchrome.css.tpl ~/.config/omarchy/themed/zen-usercontent.css.tpl
rm -f ~/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme
rm -f ~/.local/share/applications/zen.desktop ~/.local/share/icons/hicolor/scalable/apps/zen-omarchy.svg
rm -f ~/.local/state/omarchy/current/theme/zen-userchrome.css ~/.local/state/omarchy/current/theme/zen-usercontent.css
rm -f ~/.config/hypr/zen-omarchy.lua
sed -i '/-- >>> zen-omarchy >>>/,/-- <<< zen-omarchy <<</d' ~/.config/hypr/hyprland.lua
omarchy-restart-hyprctl
```

Profiles and tabs stay.

## One theme. Every surface.

Most browsers ask you to choose a theme and maintain it. Zen Omarchy reads the active Omarchy palette, the merged shell tokens in `shell.toml`, and Hyprland's live corner radius and gaps. It renders those values into the browser's own CSS. There is no browser palette to keep in sync.

![Theme pipeline from Omarchy colors, shell tokens, and Hyprland geometry to every open Zen Omarchy window](docs/theme-flow.svg)

*The renderer merges theme colors, shell tokens, and Hyprland geometry into CSS. A watcher inside the browser applies it live.*

| Change this in Omarchy | Watch it change in Zen Omarchy |
| --- | --- |
| `omarchy theme set <theme>` | Chrome, internal pages, new tab, reader mode, error pages, PDF viewer, dialogs, and print preview update in every open window |
| `omarchy display text size <size>` or `~/.config/omarchy/shell.toml` | Text, controls, spacing, and popup layout scale with the Omarchy shell |
| `decoration:rounding` in Hyprland | Controls, frames, menus, pages, and panels change corner radius |
| `general:gaps_out` in Hyprland | The page gutter and rounded page frame resize |
| A theme's terminal alpha or Omarchy's window opacity mode | Windows follow the same native Hyprland blur and opacity as the terminal |
| `omarchy theme set` while Zen is open | Visible windows restyle in place; hidden windows catch up when shown |

Themed surfaces include settings, history, downloads, add-ons, reader mode, error and blocked pages, the PDF viewer, print preview, alerts and prompts, and browser `about:` pages. Web pages keep their own colors and fonts. PDF paper stays white while the viewer takes the theme.

The browser does not add Zen's acrylic or transparent CSS layers. Hyprland owns window transparency and blur, so Omarchy's **Appearance → Windows → Window Opacity** modes stay correct: **Opaque** is solid, **Glassy** is fully glassy.

![Zen Omarchy settings using the active Omarchy theme](docs/settings.png)

*Settings uses the Omarchy palette, controls, and terminal font family.*

### Pick a palette. Keep the layout.

| Tokyo Night | Gruvbox | Catppuccin Latte |
| --- | --- | --- |
| [![Zen Omarchy new tab with Tokyo Night](docs/theme-tokyo-night.png)](docs/theme-tokyo-night.png) | [![Zen Omarchy new tab with Gruvbox](docs/theme-gruvbox.png)](docs/theme-gruvbox.png) | [![Zen Omarchy new tab with Catppuccin Latte](docs/theme-catppuccin-latte.png)](docs/theme-catppuccin-latte.png) |

*Same browser, same layout, three Omarchy themes. Select an image to open it at full size.*

## What Zen Omarchy adds to Zen

![Zen Omarchy with the MDN CSS page open](docs/main.png)

*Pinned tabs, the framed page, and the Omarchy sidebar on the MDN CSS page.*

- **Live desktop theming.** Palette, shell tokens, text size, rounded corners, page gaps, and terminal opacity follow Omarchy as it changes.
- **Keyboard-first chrome.** No New Tab button and no extra bars. `Ctrl+L` opens the command palette for search, URLs, and tabs only; `Ctrl+T` opens a new tab.
- **Framed page, deliberate spacing.** Web content sits in a rounded frame with a gutter taken from Hyprland's gap setting.
- **Pinned tabs and Library rail.** Pinned tabs are two-column tiles with 16px icons and letter badges when a site has no icon. The Library gets its own compact rail.
- **Omarchy new tab.** The new tab page shows the Omarchy wordmark on the theme background with two key hints: `Ctrl+L` and `Ctrl+Tab`.
- **Pure-page web apps.** Firefox Taskbar Tabs are enabled by default. Installed apps hide the sidebar, toolbar, gutter, and frame, so the window contains only the page.
- **Omarchy web apps.** Install the current page with `Alt+Shift+A` or from the command palette. Manage apps with `Alt+Shift+M`. Apps launch through Omarchy's desktop-entry and window-class conventions.
- **Native Omarchy notifications and shortcuts.** `Alt+Shift+L` copies the current URL. `Alt+Shift+D` sends the current video to Omarchy's yt-dlp worker. `Alt+Shift+B` toggles the Library. Install and removal send Omarchy notifications.
- **Wayland and media defaults.** Hardware video decoding (VA-API), PipeWire camera and capture, XDG desktop portals, fractional scaling, touchpad pinch gestures, hardware media keys, and media controls are on by default.
- **Quiet privacy defaults.** Tracking protection, Total Cookie Protection, fingerprinting protection, Do Not Track, and Global Privacy Control are on. Sponsored content, promotional feeds, recommendations, telemetry pings, and third-party search suggestions are off.
- **DRM video when available.** If Omarchy provides the `widevine` package (Apple Silicon includes it), the launcher adds the system CDM and the browser reads its version from the installed manifest. A Widevine update needs no browser rebuild.
- **Fresh-profile first run.** A brand-new profile gets a short Omarchy page with key hints, a theme explanation, and an import button. Existing profiles never see it.
- **No page or profile hacks.** Styles load inside the browser as agent sheets and actor stylesheets. Zen Omarchy does not install `userChrome.css` or `userContent.css`. It does not start Marionette or WebDriver, so normal sign-in checks pass.

| Command palette | Library rail |
| --- | --- |
| [![Command palette floating over the MDN CSS page](docs/palette.png)](docs/palette.png) | [![Library rail with grouped history rows](docs/library.png)](docs/library.png) |

*The command palette uses Omarchy launcher tokens. The Library rail keeps spaces and history compact.*

## Omarchy web apps

Use `Alt+Shift+A` on any http(s) page, or choose **Install as Omarchy Web App** in the command palette or the web app manager.

Zen Omarchy then:

- Reads the page title, description, web app manifest, and icons. It saves the best PNG or SVG icon, or draws a clean letter icon when the site has none.
- Writes the icon under `~/.local/share/icons/hicolor/.../apps/` and a desktop entry under `~/.local/share/applications/` with `Exec=omarchy-launch-webapp "<url>"` and a Chromium-compatible `StartupWMClass`.
- Registers a stable Taskbar Tab in every Zen profile and converts its icon to PNG for the Taskbar Tab registry.
- Sends a **Web app installed** notification.

Press `Alt+Shift+M` or choose **Manage Omarchy Web Apps** in the command palette to open the manager. It lists system and user web apps. Open any app in its own window, remove a user-installed app, or install the current page. System entries stay read-only.

When Zen Omarchy is the default browser, `omarchy-launch-browser` asks `zen-omarchy-webapp route` about normal http(s) links. A link in the scope of a registered web app opens in that app's window. Private windows and browser flags skip routing and stay in the main browser.

The same helper works from a terminal:

```bash
zen-omarchy-webapp install https://example.com
zen-omarchy-webapp list
zen-omarchy-webapp remove https://example.com
zen-omarchy-webapp route https://example.com/page
zen-omarchy-webapp launch https://example.com
```

Omarchy's `omarchy-launch-webapp` calls `zen-omarchy-webapp` when Zen Omarchy is the default. The helper finds the app name and icon from the matching desktop entry, writes the Taskbar Tab entry, focuses an existing Hyprland window with the right class, or runs:

```bash
zen-omarchy -taskbar-tab <id> -new-window <url> -container 0
```

The runtime patch reloads the profile's `taskbartabs.json` before the `-taskbar-tab` handler decides an ID is missing. A new app therefore opens with its own ID and class instead of a random duplicate. Chromium-only flags such as `--user-data-dir` and `--ignore-certificate-errors` are not used.

Window classes match Omarchy's Chromium convention (`chrome-{host}_{path}-Default`), so existing Hyprland rules, the dock, notifications, and desktop entries work without Zen-specific cases.

## First run on a fresh profile

A profile sees the Omarchy first-run page only when its creation stamp is less than 30 minutes old and the page has not been dismissed. It explains the live theme, shows the main key hints, and offers **Import from another browser** to open Zen's migration wizard.

**Start using Zen Omarchy** dismisses the page and stores one dismissal pref in that fresh profile. Existing profiles have an older creation stamp, so the page never appears and no pref is written to them. Zen's own welcome and update panels stay off.

## Keys

| Keys | Action |
| --- | --- |
| `Ctrl+L` | Open the command palette |
| `Ctrl+T` | Open a new tab |
| `Ctrl+W` | Close the tab |
| `Ctrl+Shift+T` | Reopen the closed tab |
| `Ctrl+Tab` | Go to a recent tab |
| `Ctrl+R` or `F5` | Reload the page |
| `Alt+Left` / `Alt+Right` | Go back or forward |
| `Ctrl+Shift+P` | Open a private window |
| `Alt+Shift+L` | Copy the current URL |
| `Alt+Shift+D` | Download the current video |
| `Alt+Shift+B` | Toggle the Library |
| `Alt+Shift+A` | Install the current page as an Omarchy web app |
| `Alt+Shift+M` | Manage Omarchy web apps |

The command palette searches the web, opens URLs, switches tabs, and offers the two Omarchy web app actions. It has no Quick Actions. Use `Ctrl+T` for a new tab.

## How theming works

Zen Omarchy has no palette of its own. `bin/zen-omarchy-theme` reads the active Omarchy theme, the merged shell settings, and live Hyprland options, then renders two templates:

- `share/zen-userchrome.css.tpl` → browser chrome, controls, and internal browser documents.
- `share/zen-usercontent.css.tpl` → browser-owned content documents and the new tab page.

Templates are looked up in this order:

1. `~/.config/omarchy/themed/` (your override)
2. `/usr/share/zen-omarchy/` (package)
3. `/usr/share/omarchy/default/themed/` (if Omarchy ships them)

The renderer reads these Omarchy shell tokens:

- `[font]` for the type scale, terminal/UI font families, and per-token overrides.
- `[spacing]` for spacing, control sizes, and popup layout.
- `[controls]` for normal, hover, focus, selected, pressed, and selection states.
- `[bar]` for the sidebar and toolbar surfaces.
- `[popups]` for panels and cards.
- `[menu]` for menus, menu rows, and folder popups.
- `[launcher]` for the command palette.
- `[tooltip]` for tooltips and the link status chip.

Corner radius and page gaps come from live Hyprland options. Without Hyprland, the browser uses sharp corners and the standard Omarchy panel gap.

`share/omarchy-theme.js` watches theme inputs and rendered CSS inside the browser, runs the renderer when inputs change, publishes tokens to content processes, and updates open windows. Visible windows restyle live; hidden windows sync when shown. Remote browser-owned documents (new tab, reader mode, error pages, PDF viewer) receive constructed stylesheets from a JSWindowActor, so strict page CSPs never block them and regular web pages stay untouched. Alert and prompt buttons live in a XUL shadow tree, so a small author stylesheet linked into `commonDialog.xhtml` styles them with the same live tokens.

`share/omarchy-widevine.js` reads the installed system Widevine manifest and sets the CDM version at startup. `share/zen-omarchy.lua` tags Zen Omarchy windows for Hyprland, keeps dialogs floating and Picture-in-Picture pinned, and re-renders the theme on Hyprland start or config reload.

To change the style, edit the templates in this repository and run `./install.sh` again. To test a local override without editing the repository, put a copy in `~/.config/omarchy/themed/zen-user*.css.tpl`; the home installer refreshes its own copies there on update, so reapply local edits after updating (or keep them in the repository).

## Measured behavior

Measured on an isolated fresh profile under headless Sway, with a temporary `HOME` and XDG directories. Values vary by machine, profile, and open tabs.

| Check | Result |
| --- | --- |
| Launch to ready main window | about 1.7 s from process start |
| Fresh-profile memory, proportional set size | about 760 MB across 10 processes |
| Live theme switch: browser chrome | about 0.7 s |
| Live theme switch: internal browser pages | about 0.65–0.7 s |
| Live theme switch: new tab, reader, error page | about 0.45–0.62 s |
| Live theme switch: PDF viewer | about 1.6 s |

The PDF viewer takes longer because it rebuilds the embedded viewer and toolbar styles. A plain web page stays unthemed; only browser-owned surfaces change.

## Design notes

- All browser text uses the same font family as the Omarchy shell/terminal, not a generic monospace alias.
- Type sizes, spacing, control sizes, corner radii, and borders come from `shell.toml` and Hyprland. Small elements use `min(4px, radius)`; menus, panels, controls, and page frames use the full radius.
- Browser controls use the Omarchy `[controls]` state colors, fills, borders, and widths. Menus use `[menu]`, the command palette `[launcher]`, panels `[popups]`, tooltips `[tooltip]`. Surfaces use the theme border paint when defined.
- The sidebar is the Omarchy bar surface. The page gutter is the deep background.
- Missing favicons become monogram badges, not blank squares.
- The new tab page shows the real Omarchy wordmark as a theme-tinted mask.
- The upstream Zen build used here does not include the separate DevTools interface, so there is no DevTools surface to theme.
- The first-run page is read-only for existing profiles. It appears only when `times.json` was created less than 30 minutes ago and the dismissal pref is unset.

## Files

| Path | Purpose |
| --- | --- |
| `install.sh` | Download, build, and install the home runtime; `--update` keeps profiles |
| `bin/zen-omarchy` | Launch Zen Omarchy |
| `bin/zen-omarchy-theme` | Render the active theme and shell tokens into CSS |
| `bin/zen-omarchy-webapp` | Install, manage, route, and launch Omarchy web apps as Zen Taskbar Tabs |
| `bin/zen-omarchy-update` | Update a home install; package installs point to `omarchy update` |
| `share/zen-userchrome.css.tpl` | Browser chrome and internal browser document styles |
| `share/zen-usercontent.css.tpl` | Browser-owned content document and new tab styles |
| `share/omarchy-dialog.css` | Dialog button styles for XUL shadow buttons |
| `share/theme-set.d/zen-omarchy-theme` | Omarchy `theme-set` hook for home installs |
| `share/omarchy-theme.js` | Live theme, text-size, and Hyprland token watcher |
| `share/zen-omarchy-theme-parent.sys.mjs` | Window actor parent for remote browser-owned documents |
| `share/zen-omarchy-theme-child.sys.mjs` | Window actor child that injects adopted stylesheets |
| `share/omarchy-shortcuts.js` | Native Omarchy keys, web app palette actions, and manager |
| `share/omarchy-first-run.js` | Fresh-profile first-run page and import action |
| `share/omarchy-widevine.js` | Runtime Widevine manifest version discovery |
| `share/zen-omarchy.lua` | Hyprland transparency, PiP/dialog rules, and reload integration |
| `share/firefox-omarchy-prefs.js` | Defaults for Wayland, privacy, media, and web apps |
| `share/brand.ftl`, `share/zen.desktop.in`, `share/zen-omarchy.svg` | Branding, desktop entry, and icon |
| `packaging/` | `zen-omarchy-bin` recipe, staging script, policies, and runtime patches |
| `.github/workflows/` | Validation and upstream Zen release tracking |
| `docs/omarchy-integration.md` | Package, Omarchy core, and `omarchy-pkgs` integration notes |
| `docs/` | Screenshots and diagrams |

## Development

`packaging/stage.sh` creates a self-contained `omarchy-pkgs` package directory for `zen-omarchy-bin`:

```bash
packaging/stage.sh /tmp/zen-omarchy-bin
cd /tmp/zen-omarchy-bin
makepkg -s
```

The package builds from the pinned upstream Zen release and patches the runtime at package-build time, not on the user's machine. Patch anchors fail loudly if an upstream change removes them. A daily workflow checks `zen-browser/desktop` for a new release, updates `pkgver` and both architecture checksums in `packaging/PKGBUILD.in`, and commits the bump when they change.

Run the offline smoke tests with:

```bash
python3 tests/smoke.py
```

See [`docs/omarchy-integration.md`](docs/omarchy-integration.md) for the package layout, Omarchy core changes, web app routing, tests, and integration commands.

## License

Zen Omarchy uses the Mozilla Public License 2.0. See [LICENSE](LICENSE).

Zen Browser is a separate project by the Zen OSS Team.
