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
- Omarchy web apps open as Zen Taskbar Tab windows, not Chromium windows.
- Existing `~/.config/zen` profiles, tabs, logins, and `zen.desktop` keep working.
- DRM video uses the system `widevine` package when Omarchy provides it (Apple Silicon already includes it).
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

No package script writes to a user's home directory. The browser loads its CSS through the in-browser watcher as agent sheets. The launcher clears a profile's `startupCache` once when the runtime `browser/omni.ja` changes, so package updates that keep the same Zen version still load the new scripts.

The package build patches the runtime in these places:

- `packaging/patch-runtime.sh` sets the name and branding, adds `firefox-omarchy-prefs.js` and `brand.ftl`, and inserts `omarchy-theme.js` and `omarchy-shortcuts.js` into `browser.xhtml`.
- `packaging/patch-taskbar-tabs.py` lets the `-taskbar-tab` command line handler reload the profile's `taskbartabs.json` before it creates a random-ID duplicate. This lets `zen-omarchy-webapp` register a web app while Zen is already running.
- The package declares `makedepends=('python' 'unzip' 'zip')` because package-time patching uses those tools.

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
- `default/hypr/omarchy.lua` loads `default.hypr.zen-omarchy` after `default.hypr.windows`. Omarchy's Opaque and Glassy toggles still load later and override it.
- The browser watcher keeps handling `omarchy display text size`, manual `shell.toml` edits, template changes, and fallback live updates.

### Browser lifecycle

- `bin/omarchy-runs-browser` includes `zen-bin`, so open Zen Omarchy windows are detected.
- `bin/omarchy-restart-browser` includes `zen-bin` in the clean shutdown list for the no-window case.
- `bin/omarchy-launch-browser-prewarm` stays a no-op for non-Chromium browsers. Zen has no Chromium-style background prewarm mode.

### Web apps

`bin/omarchy-launch-webapp` dispatches to `zen-omarchy-webapp` when the default browser is `zen.desktop` and the helper is installed. Other browsers keep the existing Chromium `--app=<url>` path.

`bin/zen-omarchy-webapp` in this repository and `/usr/bin/zen-omarchy-webapp` in the package:

- Validate that the URL is http or https.
- Find the app name and icon from a desktop entry. It matches the URL in `Exec=` first, or `StartupWMClass=` for bundled apps such as HEY, Zoom, Game Vibes, and Theme Studio.
- Use Chromium's window class from `omarchy-webapp-window-class` (`chrome-<host>_<path>-Default`) so existing Omarchy `StartupWMClass`, dock, notification, and Hyprland rules work unchanged.
- Write a deterministic Taskbar Tab entry to every Zen profile, copy the icon to the profile, and focus an existing Hyprland window with that class.
- Launch `zen-omarchy -taskbar-tab <id> -new-window <url> -container 0` for a new window.
- Accept extra browser arguments from Omarchy launchers. Chromium-only switches such as `--user-data-dir` and `--ignore-certificate-errors` are not used by Zen Omarchy.

The web app window class deliberately matches Omarchy's Chromium class. Existing Hyprland rules, the Omarchy dock, notification app matching, and desktop `StartupWMClass` entries then work with no extra Zen-specific rules. The browser runtime patch reloads the Taskbar Tab registry before falling back to a random-ID tab.

`manual/18-browsers.md` and `manual/19-web-apps.md` document Zen Omarchy as the default, the native shortcuts, and the Chromium-only web app flags.

### Native shortcuts and DRM

- `share/omarchy-shortcuts.js` adds `Alt+Shift+L` Copy URL and `Alt+Shift+D` Download Video, and moves Zen's Library toggle to `Alt+Shift+B`.
- Copy URL uses `nsIClipboardHelper` and calls `omarchy-notification-send`.
- Download Video calls `omarchy-chromium-ytdlp-host --download` for the current http(s) page, so the progress OSD, download path, and notifications stay native.
- `share/firefox-omarchy-prefs.js` sets the Widevine and EME prefs.
- `bin/zen-omarchy` adds `/opt/WidevineCdm/firefox/gmp-widevinecdm/system-installed` to `MOZ_GMP_PATH` when it exists. The package lists `widevine` as an optional dependency.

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
rm -f ~/.local/bin/zen-omarchy ~/.local/bin/zen-omarchy-theme ~/.local/bin/zen-omarchy-webapp
rm -f ~/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme
rm -f ~/.local/share/applications/zen.desktop
```

The package launcher prefers `/opt/zen-omarchy` and `/usr/bin/zen-omarchy-theme` when they exist, so the old developer install is not used even before cleanup. Existing profile symlinks to the rendered CSS keep working because the package renders to the same Omarchy theme output path.
