# Zen Omarchy

**Your desktop already knows what it should look like. Now your browser does too.**

Zen Omarchy is a keyboard-first fork of [Zen Browser](https://zen-browser.app) for the Omarchy desktop. It keeps Zen's vertical tabs, spaces, and Gecko engine. It drops the idea that a browser needs a color scheme of its own.

It wears the theme you already use. Change the Omarchy theme and every open Zen Omarchy window changes with it. Not on the next launch. Not after you hunt for a matching browser theme. Now. Every surface the browser draws follows the same palette, font, spacing, control states, and Hyprland geometry.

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

Run `omarchy theme set`. Every open Zen Omarchy window changes at once. The sidebar takes your Omarchy bar surface. Panels take your popup tokens. Menus take your menu tokens. The command palette takes your launcher tokens. Controls take your normal, hover, focus, selected, and pressed states. Every browser-owned page follows the palette and uses the Omarchy shell/terminal font family instead of a generic monospace fallback.

That includes the settings page, history, downloads, add-ons manager, reader mode, error and blocked pages, the PDF viewer, print preview, alerts and prompts, and the browser's internal `about:` pages. Web pages keep their own colors and fonts. The PDF paper stays white while the viewer around it takes the theme.

![Zen Omarchy settings using the active Omarchy theme](docs/settings.png)

*Settings uses the same Omarchy palette, controls, and terminal font family as the rest of the browser.*

| Change this in Omarchy | Watch this change in Zen Omarchy |
| --- | --- |
| `omarchy theme set <theme>` | Browser chrome, internal pages, new tab, reader mode, error pages, PDF viewer, dialogs, and print preview update in every open window |
| `omarchy display text size <size>` or `~/.config/omarchy/shell.toml` | Text, controls, spacing, and popup layout scale with the Omarchy shell |
| `decoration:rounding` in Hyprland | Browser controls, frames, menus, pages, and panels change corner radius |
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

- **Command palette.** Press `Ctrl+L` or click the address bar. The palette opens in the center of the window. The page and sidebar dim behind it. It searches the web, opens URLs, and switches tabs. It includes **Install as Omarchy Web App** and **Manage Omarchy Web Apps**.
- **Keyboard first.** There is no New Tab button. Press `Ctrl+T`. The footer shows a small `CTRL T` hint.
- **Live desktop geometry.** Corners and the page frame follow Hyprland's `decoration:rounding` and `general:gaps_out`. They update when Hyprland reloads its configuration.
- **Live text size.** Text and controls follow `omarchy display text size` and `~/.config/omarchy/shell.toml`.
- **Framed page.** Web content sits in a rounded frame with a gutter from the active Hyprland gap setting. Small accent marks show the page bounds.
- **Pinned tabs.** Pinned tabs show as two-column tiles with a 16px icon. If a site has no icon, the tile shows a letter badge.
- **Library rail.** The Library has its own rail with a `LIBRARY` header, compact rows, and a clear active state.
- **Omarchy new tab page.** The new tab page shows the Omarchy wordmark on an ink canvas. It also shows two useful key hints: `Ctrl+L` and `Ctrl+Tab`.
- **Pure-page web apps.** Firefox Taskbar Tabs (Web Apps) are enabled by default. Their windows hide the sidebar, toolbar, gutter, and frame, so an installed web app is only its page in its own window.
- **Omarchy web apps.** Install the page you are on as an Omarchy web app from the command palette or with `Alt+Shift+A`. Manage installed apps with `Alt+Shift+M`. When Zen Omarchy is the default browser, `omarchy-launch-webapp` and normal links for a registered app open its Taskbar Tab window with the Chromium-compatible class.
- **Native Omarchy notifications.** Copy URL, Download Video, web app install, and web app removal send native Omarchy notifications when the helper is present.
- **Native Omarchy shortcuts.** `Alt+Shift+L` copies the current URL to the system clipboard. `Alt+Shift+D` sends the current http(s) URL to Omarchy's yt-dlp download worker. `Alt+Shift+B` toggles the Library. `Alt+Shift+A` installs the current page as a web app. `Alt+Shift+M` opens the web app manager.
- **DRM video.** When Omarchy provides the `widevine` package (Apple Silicon includes it), the launcher adds its system Widevine CDM to `MOZ_GMP_PATH` and the browser reads the CDM version from the installed manifest. A Widevine package update needs no browser rebuild.
- **Wayland and media defaults.** Hardware video decoding (VA-API), PipeWire camera and capture, XDG desktop portals, fractional scaling, touchpad pinch gestures, hardware media keys, and Zen's media controls are on by default.
- **Quiet privacy defaults.** Tracking protection, Total Cookie Protection, fingerprinting protection, Do Not Track, and Global Privacy Control are on. Sponsored content, promotional feeds, recommendations, telemetry pings, and search suggestions from third-party feeds are off.
- **Fresh-profile first run.** A new profile gets a short Omarchy page with key hints, a theme explanation, and an import button. Existing profiles never see it.
- **Normal sign-in.** Zen Omarchy does not start Marionette or WebDriver. Google sign-in and other site checks accept the browser.
- **No page changes.** Zen Omarchy styles the browser only. Web pages keep their own colors, fonts, and layout.
- **No profile setup.** The fork loads its controls and page styles as agent sheets and actor stylesheets inside the browser. It does not edit `userChrome.css`, `userContent.css`, or profile settings.

| Command palette | Library rail |
| --- | --- |
| [![Command palette floating over the MDN CSS page](docs/palette.png)](docs/palette.png) | [![Library rail with grouped history rows](docs/library.png)](docs/library.png) |

*The command palette uses the Omarchy launcher tokens. The Library rail keeps spaces and history compact.*

## Install as an Omarchy web app

Use `Alt+Shift+A` on any http(s) page, or choose **Install as Omarchy Web App** in the command palette or the web app manager.

Zen Omarchy then:

- Reads the page title, description, web app manifest, and icons. If the site has no usable manifest icon, it uses a favicon or a clean letter icon.
- Writes the icon under `~/.local/share/icons/hicolor/.../apps/`.
- Creates `~/.local/share/applications/<Name>.desktop` with `Exec=omarchy-launch-webapp "<url>"` and a Chromium-compatible `StartupWMClass`.
- Registers a stable Taskbar Tab entry in every Zen profile.
- Sends a **Web app installed** notification.

Press `Alt+Shift+M` or choose **Manage Omarchy Web Apps** in the command palette to open the manager. It lists system and user web apps. You can open any app in its own window, remove a user-installed app, or install the current page. System entries stay read-only.

When Zen Omarchy is the default browser, `omarchy-launch-browser` asks `zen-omarchy-webapp route` about normal http(s) links. A link in the scope of a registered web app goes to that app's window. Private windows and browser flags skip routing and stay in the main browser.

The same helper works from a terminal:

```bash
zen-omarchy-webapp install https://example.com
zen-omarchy-webapp list
zen-omarchy-webapp remove https://example.com
zen-omarchy-webapp route https://example.com/page
zen-omarchy-webapp launch https://example.com
```

## First run on a fresh profile

A profile gets the Omarchy first-run page only when it was created in the last 30 minutes and has not dismissed the page. It shows a short theme explanation, the main key hints, and an **Import from another browser** button that opens Zen's migration wizard.

**Start using Zen Omarchy** dismisses the page and stores a single dismissal pref in that fresh profile. Existing profiles have an old creation stamp, so the page never appears there and no pref is written to them. Zen's own welcome and update panels stay off.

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

To update a home-directory install, keep your profiles and tabs, and rebuild the fork runtime:

```bash
./install.sh --update
# or, from any shell after the first install
zen-omarchy-update
```

The updater stages the new runtime next to the old one and swaps it only after the build succeeds. It checks for a running Zen Omarchy process and stops with a clear message so open windows never keep an old binary mapped. Package installs are updated with `omarchy update`; `zen-omarchy-update` tells you that when it sees the package installed.

The fork's GitHub Actions workflows validate syntax and stage the package on each change. A daily workflow checks `zen-browser/desktop` for a new upstream release, updates the package version and both upstream checksums in `packaging/PKGBUILD.in`, and commits the result. If an upstream change removes a patch anchor, the package build fails instead of shipping a partial patch.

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
| `Alt+Shift+A` | Install the current page as an Omarchy web app |
| `Alt+Shift+M` | Manage Omarchy web apps |

The command palette searches the web, opens URLs, switches tabs, and offers the two Omarchy web app actions. It has no Quick Actions. Use `Ctrl+T` to open a new tab.

## Web apps and Omarchy shortcuts

Omarchy's `omarchy-launch-webapp` calls `zen-omarchy-webapp` when Zen Omarchy is the default browser. The helper:

- Finds the app name and icon from the matching desktop entry. It matches the URL in `Exec=` first, or `StartupWMClass=` for bundled apps such as HEY, Zoom, Game Vibes, and Theme Studio.
- Writes a stable Taskbar Tab entry to every Zen profile and copies the icon to the profile.
- Focuses the existing Hyprland window when its Chromium-style class is already open.
- Runs `zen-omarchy -taskbar-tab <id> -new-window <url> -container 0` when it needs a new window.

The runtime patches the Taskbar Tab handler to reload the profile registry when the browser is already running. A new Omarchy web app then opens with its own ID and class instead of creating a random duplicate. Chromium-only flags such as `--user-data-dir` and `--ignore-certificate-errors` are not used by Zen Omarchy.

`share/omarchy-shortcuts.js` adds the native Omarchy keys and the web app palette actions and manager. Copy URL uses `nsIClipboardHelper` and calls `omarchy-notification-send`. Download Video calls `omarchy-chromium-ytdlp-host --download` for the current http(s) page. The same script moves Zen's Library toggle from `Alt+Shift+L` to `Alt+Shift+B`.

The address bar keeps Zen's page actions on the right side. These include copy link, reader view, translate, and bookmark.

## Themes and desktop tokens

Zen Omarchy does not have its own colors. It reads the active Omarchy theme and the Omarchy shell settings.

- `share/zen-userchrome.css.tpl` styles the browser chrome, controls, and internal browser documents.
- `share/zen-usercontent.css.tpl` styles browser-owned content documents and the new tab page.
- `share/omarchy-dialog.css` styles alert, confirm, and prompt buttons inside the XUL dialog shadow tree.
- `bin/zen-omarchy-theme` renders the templates from the active Omarchy theme, the merged `shell.toml`, and live Hyprland options.
- `share/theme-set.d/zen-omarchy-theme` is an Omarchy `theme-set` hook for developer installs. It finalizes the browser CSS after `omarchy theme set` swaps in the new theme.
- The package path uses `omarchy-theme-set-zen` from Omarchy's theme command, which runs `zen-omarchy-theme` on each theme switch.
- `share/omarchy-theme.js` is built into the fork runtime. It watches theme inputs and rendered CSS, runs the renderer when inputs change, publishes theme tokens to content processes, and updates open Zen windows.
- `share/zen-omarchy-theme-parent.sys.mjs` and `share/zen-omarchy-theme-child.sys.mjs` are a JSWindowActor pair that styles browser-owned remote documents (new tab, reader mode, error pages, and the PDF viewer) with constructed stylesheets.
- `share/omarchy-widevine.js` reads the installed system Widevine manifest and updates the CDM version pref at startup.
- `share/zen-omarchy.lua` tags Zen Omarchy windows for Hyprland. It keeps dialogs floating and Picture-in-Picture windows pinned, and re-renders the theme when Hyprland starts or reloads. `install.sh` copies it to `~/.config/hypr/zen-omarchy.lua` and loads it before Omarchy's toggles.

The renderer looks for its templates in this order:

1. `~/.config/omarchy/themed/` (user override)
2. `/usr/share/zen-omarchy/` (package)
3. `/usr/share/omarchy/default/themed/` (if Omarchy ships them)

Run `omarchy theme set` as usual. The browser controls, browser-owned pages, and new tab page change at once. Each visible window uses the new theme without a restart. Hidden windows sync when you show them.

To change the text size, run `omarchy display text size <size>` or edit `~/.config/omarchy/shell.toml`. The browser updates when you save the file. It uses the same `shell.toml` merge order as the Omarchy shell: the active theme first, then your `~/.config/omarchy/shell.toml`.

The browser reads these Omarchy shell tokens:

- `[font]` for the type scale, terminal/UI font families, and per-token overrides.
- `[spacing]` for spacing, control sizes, and popup layout.
- `[controls]` for normal, hover, focus, selected, pressed, and selection states.
- `[bar]` for the sidebar and toolbar surfaces.
- `[popups]` for panels and cards.
- `[menu]` for menus, menu rows, and folder popups.
- `[launcher]` for the command palette.
- `[tooltip]` for tooltips and the link status chip.

Corner radius and page gaps come from live Hyprland options. When Hyprland is not available, the browser uses sharp corners and the standard Omarchy panel gap.

To change the style, edit the templates. Then run `./install.sh` again.

## Measured behavior

These numbers come from an isolated profile and a headless Sway session, with a temp `HOME` and XDG directories. Values vary with the machine, profile, and open tabs.

| Check | Result |
| --- | --- |
| Fresh-profile launch to ready main window | about 1.7 s from process start |
| Fresh-profile memory, proportional set size | about 760 MB across 10 processes |
| Live theme switch: browser chrome | about 0.7 s |
| Live theme switch: internal browser pages | about 0.65–0.7 s |
| Live theme switch: new tab, reader, error page | about 0.45–0.62 s |
| Live theme switch: PDF viewer | about 1.6 s |

Theme switches update open windows without a restart. The PDF viewer takes longer because it rebuilds the embedded viewer and toolbar styles. A plain web page stays unthemed; only browser-owned surfaces change.

## Design notes

- All browser text uses the same font family as the Omarchy shell/terminal, not a generic monospace fallback.
- Type sizes, spacing, control sizes, corner radii, and borders come from `shell.toml` and Hyprland. The browser does not use fixed style values.
- Small elements use `min(4px, radius)`. Menus, panels, controls, and page frames use the full Hyprland radius.
- Browser controls use the Omarchy `[controls]` state colors, fills, borders, and widths. Menus use `[menu]`. The command palette uses `[launcher]`. Panels use `[popups]`. Tooltips use `[tooltip]`. Surfaces use the theme border paint when the theme defines one.
- The sidebar is the Omarchy bar surface. The page gutter is the deep background.
- Missing favicons become monogram badges. They do not show blank squares.
- The new tab page shows the real Omarchy wordmark as a theme-tinted mask.
- Remote browser-owned documents use a registered JSWindowActor. The child actor injects constructed stylesheets with `adoptedStyleSheets`, so page CSP never blocks the styles. Regular web pages are not touched.
- Alert and prompt buttons live in a XUL dialog shadow tree. A small author stylesheet linked into the dialog document styles them with the same live Omarchy tokens.
- Live updates use an in-browser file watcher and agent stylesheets for browser controls and internal documents. The browser never starts a Marionette or WebDriver session, so sign-in checks accept it.
- The upstream Zen build used here does not include the separate DevTools interface, so there is no DevTools surface to theme.
- The first-run page is read-only for existing profiles. It only shows for a profile whose creation stamp is less than 30 minutes old and is not dismissed.

## Files

| Path | Purpose |
| --- | --- |
| `install.sh` | Download, build, and install the fork runtime and integrations; `--update` rebuilds and keeps profiles |
| `bin/zen-omarchy` | Start Zen Omarchy |
| `bin/zen-omarchy-theme` | Render the active theme and shell tokens into CSS |
| `bin/zen-omarchy-webapp` | Install, manage, route, and launch Omarchy web apps as Zen Taskbar Tab windows |
| `bin/zen-omarchy-update` | Update a home-directory install; package installs point to `omarchy update` |
| `share/zen-userchrome.css.tpl` | Browser chrome and internal browser document styles |
| `share/zen-usercontent.css.tpl` | Browser-owned content document and new tab styles |
| `share/omarchy-dialog.css` | Dialog button styles for XUL shadow buttons |
| `share/theme-set.d/zen-omarchy-theme` | Omarchy `theme-set` hook |
| `share/omarchy-theme.js` | Live theme and text-size watcher built into the fork runtime |
| `share/zen-omarchy-theme-parent.sys.mjs` | Window actor parent for remote browser-owned documents |
| `share/zen-omarchy-theme-child.sys.mjs` | Window actor child that injects adopted stylesheets |
| `share/omarchy-shortcuts.js` | Native Omarchy keys, web app palette actions, and web app manager |
| `share/omarchy-first-run.js` | Fresh-profile first-run page and import button |
| `share/omarchy-widevine.js` | Runtime Widevine manifest version discovery |
| `share/zen-omarchy.lua` | Hyprland transparency, PiP/dialog rules, and reload integration |
| `share/firefox-omarchy-prefs.js` | Fork default settings for Wayland, privacy, media, and web apps |
| `share/brand.ftl` | Fork name and branding |
| `share/zen.desktop.in` | Desktop entry template |
| `share/zen-omarchy.svg` | App icon |
| `packaging/` | `omarchy-pkgs` package recipe, staging script, and build-time runtime patches |
| `.github/workflows/` | Validation and upstream Zen release tracking |
| `docs/` | Screenshots and integration notes |

## Remove

For a package install, remove the package:

```bash
omarchy remove browser zen
```

For a home-directory install, run these commands. Your Zen profile and tabs stay.

```bash
rm -rf ~/.local/opt/zen-omarchy
rm -f ~/.local/bin/zen-omarchy ~/.local/bin/zen-omarchy-theme ~/.local/bin/zen-omarchy-webapp ~/.local/bin/zen-omarchy-update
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
