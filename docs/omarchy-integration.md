# Shipping Zen Omarchy with Omarchy

Zen Omarchy is a fork of Zen Browser. The home-directory `install.sh` is useful for working on this repository or testing it now. Run it from a checkout, or run `curl -fsSL https://raw.githubusercontent.com/Natetgmaxwell/zen-omarchy/master/install.sh | bash`. The shipping path is a normal `zen-omarchy-bin` pacman package from `omacom/omarchy-pkgs` plus core integration in `omacom/omarchy`.

## The user experience

- New Omarchy installs include `zen-omarchy-bin` as the default browser.
- Install or select the browser from Omarchy:

  ```bash
  omarchy install browser zen
  omarchy default browser zen
  ```

- Update it with normal system updates:

  ```bash
  omarchy update
  ```

- Theme changes, `omarchy display text size`, and Hyprland rounding or gap changes update the browser live.
- Every browser-owned surface follows the theme: chrome, settings, history, downloads, add-ons, internal pages, new tab, reader mode, error pages, PDF viewer, print preview, and dialogs. Web pages keep their own styles.
- Install a page as an Omarchy web app from the browser with `Alt+Shift+A`, the command palette, or the web app manager. Manage apps with `Alt+Shift+M`.
- Omarchy web apps open as Zen Taskbar Tab windows, not Chromium windows. Links in an app's scope route to its window when Zen Omarchy is the default browser.
- A fresh profile gets a short Omarchy first-run page with key hints, a theme explanation, and a browser import button. Existing profiles are not touched.
- Existing `~/.config/zen` profiles, tabs, logins, and `zen.desktop` keep working.
- DRM video uses the system `widevine` package when Omarchy provides it (Apple Silicon already includes it). The CDM version comes from the installed manifest, not a hard-coded version.
- Wayland, media, privacy, and web-app defaults ship in `share/firefox-omarchy-prefs.js` and `packaging/policies.json`.
- Existing `Alt+Shift+L` and `Alt+Shift+D` shortcuts work through native Zen code.

## Package layout

`packaging/stage.sh` turns this repository into a self-contained package directory for `omacom/omarchy-pkgs`. The package recipe is in `pkgbuilds/zen-omarchy-bin`.

- Package name: `zen-omarchy-bin`
- Provides: `zen-browser=$pkgver`
- Conflicts: `zen-browser`, `zen-browser-bin`
- Builds from the pinned upstream Zen release and patches the runtime at package build time, not on the user's machine.
- Installs:
  - `/opt/zen-omarchy/` — patched Zen runtime
  - `/usr/bin/zen-omarchy` — launcher
  - `/usr/bin/zen-browser` — compatibility symlink for Omarchy's browser checks
  - `/usr/bin/zen-omarchy-theme` — CSS renderer
  - `/usr/bin/zen-omarchy-webapp` — Taskbar Tab web app helper
  - `/usr/share/zen-omarchy/` — CSS templates and Hyprland module
  - `/usr/share/applications/zen.desktop` — keeps Omarchy's `zen.desktop` browser ID
  - `/usr/share/icons/hicolor/.../apps/zen-omarchy.*` — icons

No package script writes to a user's home directory. The browser loads its CSS through the in-browser watcher as agent sheets and actor stylesheets. The launcher clears a profile's `startupCache` once when the runtime `browser/omni.ja` changes, so package updates that keep the same Zen version still load the new scripts.

The package build patches the runtime in these places:

- `packaging/patch-runtime.sh` sets the name and branding, installs `distribution/policies.json`, appends `firefox-omarchy-prefs.js` to the default prefs, and adds `brand.ftl`.
- It inserts `omarchy-theme.js`, `omarchy-shortcuts.js`, `omarchy-first-run.js`, and `omarchy-widevine.js` into `browser.xhtml`.
- It embeds `omarchy-dialog.css` in `browser/omni.ja` and links it into `chrome://global/content/commonDialog.xhtml`, because alert and prompt buttons live in a XUL shadow tree that an agent sheet cannot cross.
- It installs the `ZenOmarchyThemeParent` and `ZenOmarchyThemeChild` JSWindowActor modules in `browser/omni.ja` under `actors/`. The actor themes browser-owned remote documents (new tab, reader mode, error pages, PDF viewer) with constructed `CSSStyleSheet` objects and `adoptedStyleSheets`, so CSP never blocks the styles and regular web pages stay untouched.
- `packaging/patch-command-palette.py` adds **Install as Omarchy Web App** and **Manage Omarchy Web Apps** to Zen's command palette.
- `packaging/patch-taskbar-tabs.py` lets the `-taskbar-tab` command line handler reload the profile's `taskbartabs.json` before it creates a random-ID duplicate. This lets `zen-omarchy-webapp` register a web app while Zen is already running.
- `packaging/policies.json` sets `EnableTrackingProtection` with `Locked: false`. Firefox's Standard content-blocking category otherwise resets `privacy.trackingprotection.enabled` and `privacy.trackingprotection.pbmode.enabled` to false. The policy keeps tracking protection on while leaving user control.
- The package declares `makedepends=('python' 'unzip' 'zip')` because package-time patching uses those tools. `librsvg` is an optional dependency for rasterizing downloaded SVG web app icons into Taskbar Tab PNGs (ImageMagick also works when present).
- Patch anchors fail loudly if an upstream Zen change removes them.

## Omarchy core integration

The Omarchy changes are prepared in the `zen-omarchy` branch of the `omarchy` worktree.

### Default browser and install

- `install/omarchy-base.packages` replaces `google-chrome` with `zen-omarchy-bin`. The existing Apple Silicon `widevine` package stays in `install/omarchy-aarch64-apple.packages`; x86_64 has no Omarchy `widevine` package, so the browser package lists `widevine` as an optional dependency.
- `default/applications/mimeapps.list` maps `x-scheme-handler/http` and `x-scheme-handler/https` to `zen.desktop`.
- `bin/omarchy-provision-user` sets `zen.desktop` as the default for web handlers with `xdg-mime`.
- `bin/omarchy-default-browser` keeps the `zen` command, `zen-browser` command check, and `zen.desktop` ID. The display name is `Zen Omarchy`.
- `bin/omarchy-install-browser` installs `zen-omarchy-bin` for the `zen` branch and announces `Zen Omarchy`.
- `bin/omarchy-remove-browser` drops `zen-omarchy-bin` for the `zen` branch.
- `bin/omarchy-apply-app-setup` and `install/helpers/browser-policy.sh` use `/opt/zen-omarchy/distribution` for Zen policies.
- `default/omarchy/curated.packages` lists `zen-omarchy-bin`.
- `default/omarchy/omarchy-menu.jsonc` and `default/i18n/en/menu.json` use `zen-omarchy-bin` guards and `Zen Omarchy` labels for setup, install, and remove.

Existing installs keep their current default browser. Switch them with `omarchy default browser zen`.

### Live theme and Hyprland integration

- `bin/omarchy-theme-set-zen` runs `zen-omarchy-theme` when the command is installed.
- `cmd/omarchy-theme/set.go` runs `omarchy-theme-set-zen` from `otherThemeCommands`.
- `default/hypr/zen-omarchy.lua` marks main windows and Taskbar Tab windows as Omarchy transparent windows. It follows the active theme's terminal opacity and re-renders Zen CSS on Hyprland start or config reload.
- The same module adds explicit browser-class rules for Zen dialogs and Picture-in-Picture windows. Dialogs float and center; PiP floats, pins, keeps aspect ratio, and sits in the corner at a fixed size.
- `default/hypr/omarchy.lua` loads `default.hypr.zen-omarchy` after `default.hypr.windows`. Omarchy's Opaque and Glassy toggles still load later and override it.
- The browser watcher keeps handling `omarchy display text size`, manual `shell.toml` edits, template changes, and fallback live updates.

### Browser lifecycle

- `bin/omarchy-runs-browser` includes `zen-bin`, so open Zen Omarchy windows are detected.
- `bin/omarchy-restart-browser` includes `zen-bin` in the clean shutdown list for the no-window case.
- `bin/omarchy-launch-browser-prewarm` stays a no-op for non-Chromium browsers. Zen has no Chromium-style background prewarm mode.

### Web apps

`bin/omarchy-launch-webapp` dispatches to `zen-omarchy-webapp` when the default browser is `zen.desktop` and the helper is installed. Other browsers keep the existing Chromium `--app=<url>` path.

`bin/omarchy-launch-browser` also routes normal http(s) links through `zen-omarchy-webapp route` when `zen.desktop` is the default browser and the helper exists. A registered web app opens in its own window. Private launches and browser flags, such as `--private`, bypass routing and stay in the main browser.

`bin/zen-omarchy-webapp` in this repository and `/usr/bin/zen-omarchy-webapp` in the package:

- Validate that the URL is http or https. Routing matches host and non-default port across http and https, so `localhost:3000` never captures `localhost:8080`.
- Provide `install`, `remove`, `list`, `route`, and `launch` subcommands, plus JSON output for the in-browser manager. A bare URL still works as a launcher.
- Find the app name and icon from a desktop entry. They match the URL in `Exec=` first, or `StartupWMClass=` for bundled apps such as HEY, Zoom, Game Vibes, and Theme Studio.
- For browser installs, read the page title, description, web app manifest, and icons. Save the best PNG or SVG icon when available; otherwise use a clean letter icon. Write the icon under `$XDG_DATA_HOME/icons/hicolor/.../apps/`.
- Create a user desktop entry under `$XDG_DATA_HOME/applications/` with `Exec=omarchy-launch-webapp "<url>"` and the Chromium window class from `omarchy-webapp-window-class` (`chrome-<host>_<path>-Default`).
- Register the app in every Zen profile with the same Taskbar Tab entry. Taskbar Tabs expect PNG icons, so SVG icons are rasterized with `rsvg-convert` (or ImageMagick) when available; otherwise Zen uses its default icon. Then focus an existing Hyprland window with that class, or launch `zen-omarchy -taskbar-tab <id> -new-window <url> -container 0`.
- Send Omarchy notifications for **Web app installed** and **Web app removed**.
- List user-installed apps as removable and system web app entries as read-only.
- Reload the Taskbar Tab registry in the running browser through the runtime patch so a new app opens with its own ID and class instead of creating a random duplicate.
- Accept extra browser arguments from Omarchy launchers. Chromium-only switches such as `--user-data-dir` and `--ignore-certificate-errors` are not used by Zen Omarchy.

The in-browser UI lives in `share/omarchy-shortcuts.js`:

- Command palette actions call `zen-omarchy-webapp` through the privileged command runner.
- `Alt+Shift+A` installs the current http(s) page and opens the manager with the result.
- `Alt+Shift+M` opens the styled Web Apps panel. It shows the current page, an install button, the installed app list, and Open/Remove actions.
- Install, remove, and copy actions report through Omarchy notifications when the helper is present.

The web app window class deliberately matches Omarchy's Chromium class. Existing Hyprland rules, the Omarchy dock, notification app matching, and desktop `StartupWMClass` entries then work with no extra Zen-specific rules.

`manual/18-browsers.md` and `manual/19-web-apps.md` document Zen Omarchy as the default, the native shortcuts, and the Chromium-only web app flags.

### Native shortcuts and DRM

- `share/omarchy-shortcuts.js` adds `Alt+Shift+L` Copy URL, `Alt+Shift+D` Download Video, `Alt+Shift+A` Install Web App, and `Alt+Shift+M` Manage Web Apps, and moves Zen's Library toggle to `Alt+Shift+B`.
- Copy URL uses `nsIClipboardHelper` and calls `omarchy-notification-send`.
- Download Video calls `omarchy-chromium-ytdlp-host --download` for the current http(s) page, so the progress OSD, download path, and notifications stay native.
- `share/firefox-omarchy-prefs.js` enables EME, Widevine visibility, hardware media keys, Zen media controls, and MPRIS-related media prefs.
- `bin/zen-omarchy` adds `/opt/WidevineCdm/firefox/gmp-widevinecdm/system-installed` to `MOZ_GMP_PATH` when it exists. `share/omarchy-widevine.js` reads `manifest.json` from the installed CDM paths at startup and writes its version to `media.gmp-widevinecdm.version`, with autoupdate off. A `widevine` package update therefore needs no browser rebuild.
- The package lists `widevine` as an optional dependency.

### Wayland, privacy, and first-run defaults

- `share/firefox-omarchy-prefs.js` turns on hardware video decoding, VA-API, PipeWire camera/capture, XDG desktop portals for file picking, MIME handling, URI opening, location, settings, and notifications, fractional scaling, touchpad pinch and three-finger gestures, touchscreen swipe, and native Wayland behavior. IME support stays on Gecko's native Wayland path.
- Privacy defaults turn on tracking protection, Total Cookie Protection (`network.cookie.cookieBehavior=5`), social/email/fingerprint/cryptomining tracking protection, Do Not Track, Global Privacy Control, and fingerprinting protection. Sponsored tiles, unified ads, snippets, highlights, recommendations, usage upload, Quick Suggest feeds, weather, and trending suggestions are off. The `EnableTrackingProtection` policy keeps tracking protection active under the Standard category without locking it.
- Zen welcome/update messaging is off. `share/omarchy-first-run.js` shows the Omarchy first-run overlay only when the profile's `times.json` creation stamp is less than 30 minutes old and `zen.omarchy.firstRunDismissed` is not set. It explains the live theme, lists key hints, and opens Zen's migration wizard. Dismissing writes one pref to that fresh profile. Existing profiles never see the page and are never written to.

### Measured behavior

Measured on an isolated fresh profile under headless Sway, with a temp `HOME` and XDG directories:

- Launch from process start to a ready main window: about 1.7 s.
- Fresh-profile memory: about 760 MB proportional set size across 10 processes (RSS about 1.39 GB because shared pages count in each process).
- Live theme switch with a mutated `colors.toml` rendered by the watcher: browser chrome and parent internal documents update in about 0.65–0.7 s; new tab, reader, and error pages in about 0.45–0.62 s; PDF viewer in about 1.6 s.
- Alert button computed styles followed the Omarchy control tokens after linking `omarchy-dialog.css`; print preview toolbar and panel followed the theme while the paper stayed white.

### Update and release automation

- Home-directory updates use `install.sh --update` or `zen-omarchy-update`. The installer stages the runtime at `${FORK}.new`, builds it with the same `patch-runtime.sh` as the package, and swaps it in only after success. It refuses to replace a running fork runtime; profiles and tabs stay untouched.
- `zen-omarchy-update` detects the pacman package and points to `omarchy update` instead of overwriting a package install.
- `.github/workflows/validate.yml` checks shell and Python syntax, checks browser script syntax with `node --check`, and stages the package.
- `.github/workflows/upstream-release.yml` checks `zen-browser/desktop` daily, runs `packaging/update-upstream-version.sh`, updates `pkgver` and both architecture checksums in `packaging/PKGBUILD.in`, validates the staged recipe, and commits the version bump.

### Tests

Run these Omarchy checks after changes:

```bash
bash test/shell.d/launch-browser-test.sh
bash test/shell.d/default-apps-test.sh
bash test/shell.d/browser-policy-dir-test.sh
bash test/shell.d/menu-guards-test.sh
bash test/shell.d/menu-test.sh
bash test/shell.d/i18n-test.sh
bash test/shell.d/provision-user-test.sh
bash test/shell.d/theme-set-retint-order-test.sh
bash test/shell.d/theme-set-budget-test.sh
(cd cmd/omarchy-theme && go test ./...)
(cd cmd/omarchy-computer && go test ./...)
(cd cmd/omarchy-agents && go test ./...)
```

Run the fork's offline smoke tests:

```bash
python3 tests/smoke.py
```

Run these package checks in `omarchy-pkgs`:

```bash
python3 tests/recipe-hygiene.py
bash tests/pinned-sources.sh
bash tests/package-metadata.sh
bash tests/pkgname-unique.sh
bash tests/pgp-keys-vendored.sh
bin/release-owners --check
```

## Not a shell plugin

Zen Omarchy is not an Omarchy shell plugin.

Omarchy plugins are unsandboxed QML/JS components loaded into the Quickshell desktop process. They can add bar widgets, panels, overlays, menus, and services under `~/.config/omarchy/plugins`. They are user-level, cloned from git, and cannot install a browser runtime, provide `/usr/bin/zen-browser`, update a pacman package, or own `zen.desktop` and XDG browser handling. Putting the browser in a shell plugin would also tie browser theming to the shell process being alive.

Use the pacman package in `omarchy-pkgs` plus core Omarchy integration. A small optional shell plugin could still add a Zen Omarchy bar widget or menu shortcut later, but it is not part of the shipping path.

## Remaining upstream work

- Push the `omarchy` branch and open a pull request in `omacom/omarchy`.
- Push `pkgbuilds/zen-omarchy-bin` and open a pull request in `omacom/omarchy-pkgs`.
- The package metadata watches `zen-browser/desktop`. When a new Zen release appears, the sync updates `pkgver` and both upstream checksums. A changed upstream runtime that breaks a patch anchor fails the build instead of shipping a partial patch.
- Decide whether upstream `zen-browser-bin` stays in `omarchy-pkgs` for users who want stock Zen. Both packages conflict and provide `zen-browser`.

## Migrating a developer install

Machines that used `./install.sh` before the package can keep their tabs and profile. After the package is installed, remove the old user-level copies so `PATH` and desktop lookup use the package:

```bash
rm -rf ~/.local/opt/zen-omarchy
rm -f ~/.local/bin/zen-omarchy ~/.local/bin/zen-omarchy-theme ~/.local/bin/zen-omarchy-webapp ~/.local/bin/zen-omarchy-update
rm -f ~/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme
rm -f ~/.local/share/applications/zen.desktop
```

The package launcher prefers `/opt/zen-omarchy` and `/usr/bin/zen-omarchy-theme` when they exist, so the old developer install is not used even before cleanup. Existing profile symlinks to the rendered CSS keep working because the package renders to the same Omarchy theme output path.
