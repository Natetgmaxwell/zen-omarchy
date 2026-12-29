# Shipping Zen Omarchy with Omarchy

Zen Omarchy is a fork of Zen Browser. The developer `install.sh` is useful for working on this repository, but it is not the final user path. The final path is a normal Omarchy package with native Omarchy integration.

## The intended user experience

- Install and select the browser from Omarchy:

  ```bash
  omarchy install browser zen
  omarchy default browser zen
  ```

- Update it with normal system updates:

  ```bash
  omarchy update
  ```

- Theme changes, `omarchy display text size`, and Hyprland rounding or gap changes update the browser live.
- Web apps from Omarchy open as Zen Taskbar Tab windows, not Chromium windows.
- Existing `~/.config/zen` profiles, tabs, logins, and `zen.desktop` keep working.

There is no clone, patch, copy, profile edit, per-user hook, or restart command in this flow.

## Package layout

`packaging/stage.sh` turns this repository into a self-contained package directory suitable for a pull request to `omacom/omarchy-pkgs`:

- Package name: `zen-omarchy-bin`
- Provides: `zen-browser`
- Conflicts: `zen-browser`, `zen-browser-bin`
- Builds from the pinned upstream Zen release and patches the runtime at package build time, not on the user's machine.
- Installs:
  - `/opt/zen-omarchy/` — patched Zen runtime
  - `/usr/bin/zen-omarchy` — launcher
  - `/usr/bin/zen-browser` — compatibility symlink for Omarchy's browser checks
  - `/usr/bin/zen-omarchy-theme` — CSS renderer
  - `/usr/share/zen-omarchy/` — CSS templates and Hyprland module
  - `/usr/share/applications/zen.desktop` — keeps Omarchy's `zen.desktop` browser ID
  - `/usr/share/icons/hicolor/.../apps/zen-omarchy.*` — icons

No package script writes to a user's home directory. The browser loads its CSS through the in-browser watcher as agent sheets. The launcher clears a profile's `startupCache` once when the runtime `browser/omni.ja` changes, so package updates that keep the same Zen version still load the new watcher.


## Not a shell plugin

Zen Omarchy should not be an Omarchy shell plugin.

Omarchy plugins are unsandboxed QML/JS components loaded into the Quickshell desktop process. They can add bar widgets, panels, overlays, menus, and services under `~/.config/omarchy/plugins`. They are user-level, cloned from git, and cannot install a browser runtime, provide `/usr/bin/zen-browser`, update a pacman package, or own `zen.desktop` and XDG browser handling. Putting the browser in a shell plugin would also tie browser theming to the shell process being alive.

Use a pacman package in `omarchy-pkgs` plus core Omarchy integration. A small optional shell plugin could still add a Zen Omarchy bar widget or menu shortcut later, but it is not part of the 100x path.

## Omarchy changes needed

These changes belong in `omacom/omarchy` and `omacom/omarchy-pkgs`.

### Browser install, default, and removal

- `bin/omarchy-install-browser`
  - Change the `zen` branch to install `zen-omarchy-bin` from the Omarchy repository with `omarchy-pkg-add`.
  - Run `browser_policy_setup_firefox_distribution /opt/zen-omarchy/distribution`.
  - Keep `post-install zen` dispatch and the Wayland setup.
- `bin/omarchy-remove-browser`
  - Change the `zen` branch to drop `zen-omarchy-bin`.
  - Keep the fallback desktop ID `zen.desktop`.
- `bin/omarchy-default-browser`
  - Keep the `zen` command, `zen-browser` command check, and `zen.desktop` ID. The package provides all three, so existing scripts and menu actions continue to work.
  - Optionally update the display name to "Zen Omarchy".
- `install/helpers/browser-policy.sh`
  - Add `/opt/zen-omarchy/distribution` to the Firefox policy paths if Omarchy wants to manage the policy file on install.
- `default/omarchy/omarchy-menu.jsonc`
  - Change the three Zen package guards from `omarchy-pkg-present zen-browser-bin` to `omarchy-pkg-present zen-omarchy-bin` (Setup > Defaults > Browser, Install > Browser, Remove > Browser).
  - Update labels and `default/i18n/*/menu.json` only if the browser is renamed in the menu.

### Live theme and Hyprland integration

- Add `bin/omarchy-theme-set-zen`:

  ```bash
  #!/bin/bash
  if omarchy-cmd-present zen-omarchy-theme; then
    zen-omarchy-theme
  fi
  ```

- Add `omarchy-theme-set-zen` to `other_theme_commands` in `bin/omarchy-theme-set`.
- Add the Hyprland module from `share/zen-omarchy.lua` to Omarchy's default Hyprland configuration, loaded before `default.hypr.toggles` so Opaque and Glassy modes still override it. Its window rule matches only `.*Zen Omarchy$`, so it is safe when the package is not installed.
- Keep the browser watcher for `omarchy display text size`, manual `shell.toml` edits, template changes, and fallback live updates.

### Browser lifecycle

- `bin/omarchy-runs-browser`: add `zen-bin` to the process list so open Zen Omarchy windows are detected.
- `bin/omarchy-restart-browser`: include `zen-bin` in the clean shutdown list for the no-window case. With windows open, the existing "close windows to restart" message is then correct.
- `bin/omarchy-launch-browser-prewarm`: leave non-Chromium browsers as a no-op. Zen has no Chromium-style background prewarm mode.

### Web apps

`bin/omarchy-launch-webapp` currently supports Chromium-family browsers only and passes `--app=<url>`. If Zen Omarchy is the default browser, Omarchy's preinstalled web apps fail with "web apps need a Chromium-based browser".

For a complete Omarchy browser, extend `omarchy-launch-webapp` to dispatch to a Zen helper when the default browser is `zen.desktop`. The helper needs to:

- Register a Taskbar Tab entry in every Zen profile (`taskbartabs/taskbartabs.json`, a stable UUID, hostname scopes, start URL, name, shortcut path, and icon).
- Launch `zen-omarchy -taskbar-tab <uuid> -new-window <url> -container 0` when the window is not open.
- Focus the existing window when it is already open.
- Resolve the app name and icon from the matching desktop entry.
- Accept extra browser arguments used by Omarchy launchers, or reject unsupported Chromium-only flags cleanly.

Web apps also assume Chromium window classes across Omarchy. Update these together:

- `bin/omarchy-webapp-window-class` generates `chrome-<host>_<path>-Default` classes.
- `bin/omarchy-webapp-install` writes desktop entries with `StartupWMClass=chrome-...` and uses `omarchy-launch-or-focus-webapp` patterns.
- `shell/plugins/dock/Dock.qml`, `DockModel.js`, and `shell/plugins/notifications/Service.qml` recognize `chrome-` classes for icons and notification replacement.
- Hyprland rules for the captive portal and Game Vibes match `chrome-...` classes.
- `default/hypr/apps/browser.lua` tags `zen` as a Firefox-based browser, but Zen Taskbar Tab windows use the app's own class, not `zen`.

The existing `zen-x-app` and `omarchy-zen-x-install` scripts in the personal `omarchy-config` repository are a working proof of this pattern for one app, including the custom window class and dock icon mapping. A generic helper belongs in the package and an Omarchy web-app integration should call it.

### Browser parity notes

- Omarchy's Copy URL and Download Video extensions are Chromium-only. If Zen Omarchy becomes Omarchy's default browser, add native shortcuts and native messaging helpers or document their absence. Omarchy's Chromium native-messaging installers only write Chromium profile directories.
- Test Widevine/DRM streaming. The `widevine` package registers a CDM for Chromium and Firefox; verify whether Zen Omarchy needs a `/opt/widevine` link or a policy change before it becomes the default.
- `omarchy-launch-browser-prewarm` is Chromium-only. Keep Zen as a no-op there unless Zen gains a real background mode.
- `omarchy-cmd-browser-handoff` is Chromium-only. Zen's own single-instance handoff is slower but correct; add a Zen path only if cold-launch latency matters.
- Captive portal sign-in launches an isolated Chromium profile. That can stay Chromium-specific unless Omarchy wants one browser for every flow.
- Update `manual/23-browsers.md` and its translations: Zen Omarchy gets live Omarchy theming and native compositor transparency, unlike upstream Zen.
- Update `etc/skel/.config/mimeapps.list` or the first-run default browser setup if Zen Omarchy should be the default on new installs. Existing installs keep the standard `omarchy default browser zen` flow.
- Add `replaces=('zen-browser-bin')` only with maintainer agreement, so existing upstream Zen installs migrate without a manual `pacman -R` or file conflict.

## Suggested rollout

1. Add the `zen-omarchy-bin` recipe to `omarchy-pkgs` using the output of `packaging/stage.sh`.
2. Update `omarchy-install-browser`, `omarchy-remove-browser`, and the menu guards so `omarchy install browser zen` installs the fork.
3. Add `omarchy-theme-set-zen` and the Hyprland module to the Omarchy defaults.
4. Add generic Zen Taskbar Tab support to `omarchy-launch-webapp`.
5. Update the manual and, if desired, make Zen Omarchy the default browser in the base package set.

## Migrating a developer install

Machines that used `./install.sh` before the package can keep their tabs and profile. After the package is installed, remove the old user-level copies so `PATH` and desktop lookup use the package:

```bash
rm -rf ~/.local/opt/zen-omarchy
rm -f ~/.local/bin/zen-omarchy ~/.local/bin/zen-omarchy-theme
rm -f ~/.config/omarchy/hooks/theme-set.d/zen-omarchy-theme
rm -f ~/.local/share/applications/zen.desktop
```

The package launcher prefers `/opt/zen-omarchy` and `/usr/bin/zen-omarchy-theme` when they exist, so the old developer install is not used even before cleanup. Existing profile symlinks to the rendered CSS keep working because the package renders to the same Omarchy theme output path.
