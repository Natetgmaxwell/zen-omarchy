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

The existing `zen-x-app` and `omarchy-zen-x-install` scripts in the personal `omarchy-config` repository are a working proof of this pattern for one app. A generic helper belongs in the package and an Omarchy web-app integration should call it.

### Browser parity notes

- Omarchy's Copy URL and Download Video extensions are Chromium-only. If Zen Omarchy becomes Omarchy's default browser, add native equivalents or document their absence.
- Update `manual/23-browsers.md` and its translations: Zen Omarchy gets live Omarchy theming and native compositor transparency, unlike upstream Zen.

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
