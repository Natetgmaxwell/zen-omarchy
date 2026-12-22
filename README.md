# Zen Omarchy

A keyboard-first Omarchy fork of [Zen Browser](https://zen-browser.app) (1.27b).

It keeps Zen's vertical tabs, spaces and Gecko engine, and replaces the
mouse-heavy browser chrome with an Omarchy-native layer:

- **Omarchy Command Rail** — centered command palette (`Ctrl+L` or click the
  address strip). While open, the page dims and the sidebar recedes.
- **No new tab button.** No row, no footer `+`. New tabs are `Ctrl+T`, with a
  quiet `CTRL T` legend in the footer where the button used to be.
- **Integrated Omarchy themes.** The active Omarchy palette renders into
  `chrome/userChrome.css` and the new tab canvas; `omarchy theme set` restyles a
  running Zen live via the `zen-reload` hook. No rounded corners, no blur, no
  transparency.
- **Omarchy new tab canvas.** `Ctrl+T` lands on an ink start page with the
  Omarchy wordmark, a keyboard-first caption, and two core keyboard cues.
- **Flat rail layout.** Workspace switcher, two-column pinned-tile shelf, crisp
  monospaced metadata, framed web content on an ink gutter.


## Design language (from Omarchy's shell)

The chrome follows the tokens Omarchy's own shell uses in `Commons/Style.qml`,
`Commons/Color.qml`, and `default/themed/shell.toml.tpl`:

- **One monospace family** for the whole UI (bar, launcher, menus, tabs), ligatures off.
- **Type scale:** 10px bold tracked captions, 11px small labels, 12px body, 13–14px titles.
- **Spacing scale:** 4px base with 6/8/10/12px gaps; 10px rail inset, 6px tile gap.
- **Control states:** 4% idle, 8% hover, 18% selected, 20% pressed foreground fills;
  1px normal borders, accent left rails, no shadows, no rounding.
- **Surfaces:** sidebar = lifted Omarchy bar surface; canvas/gutter = deep background;
  popups = 95%-opaque background with a 2px gradient active border.
- **Motion:** 140ms `cubic-bezier(0.23, 1, 0.32, 1)` ease-out.
- **Focus:** page framed in a 10px gutter with hairline edge and accent corner ticks.
- **Library panel:** dedicated `LIBRARY` rail, compact uppercase rows, accent
  active state, borderless empty-state ledger, full-bleed footer.
- **Favicons:** 16px crisp icons; missing/unloaded icons become 1-character monogram badges
  inside a hairline plate instead of blank placeholder squares.

## Install

```bash
cd ~/Work/zen-omarchy
./install.sh
```

No sudo. The installer:

1. Copies `/opt/zen-browser-bin` to `~/.local/opt/zen-omarchy` (the fork runtime).
2. Patches the fork's `browser/omni.ja` with fork defaults and `Zen Omarchy`
   branding (the upstream install is untouched).
3. Installs the launcher, theme engine, Omarchy theme template + live hook,
   icon, and `zen.desktop` entry (same desktop id, so external links keep
   opening in Zen).
4. Links existing Zen profiles' `chrome/userChrome.css` and `userContent.css` to
   the rendered theme files.
5. Renders the active theme and pushes it into a running Zen live.

Restart Zen once after install to switch from the upstream binary to the fork
runtime. The live theme and command-palette pref work before restarting.

## Keyboard

| Keys | Action |
|---|---|
| `Ctrl+L` | Centered command palette (URLs, search, switch tabs) |
| `Ctrl+T` | New tab |
| `Ctrl+W` | Close tab |
| `Ctrl+Shift+T` | Reopen closed tab |
| `Ctrl+Tab` | Recently used tabs (MRU) |
| `Ctrl+R` / `F5` | Reload |
| `Alt+Left` / `Alt+Right` | Back / forward |
| `Ctrl+Shift+P` | New private window |

## Themes

- Source template: `share/zen-userchrome.css.tpl`
- Installed to: `~/.config/omarchy/themed/zen-userchrome.css.tpl`
- Rendered to: `~/.local/state/omarchy/current/theme/zen-userchrome.css`
- Live hook: `~/.config/omarchy/hooks/theme-set.d/zen-reload`

The hook registers the theme as an `AGENT_SHEET` scoped to
`chrome://browser/content/browser.xhtml`, so live updates outrank the startup
`userChrome.css` sheet and never touch web pages. `zen-omarchy-theme --ensure`
runs before each launch to keep the rendered CSS in sync with the active
Omarchy theme.

## Layout

```
bin/zen-omarchy             launcher (theme ensure + fork runtime + marionette)
bin/zen-omarchy-theme       render active Omarchy palette into userChrome.css
share/zen-userchrome.css.tpl
share/zen-usercontent.css.tpl   new tab canvas
share/zen-reload            Omarchy theme-set hook (chrome + content)
share/firefox-omarchy-prefs.js  fork defaults appended to browser/omni.ja
share/brand.ftl             fork branding
share/zen.desktop.in        desktop entry template
share/zen-omarchy.svg       icon
install.sh
```

## Elon's algorithm applied

- **Questioned requirements:** the URL bar stays in the sidebar? No — the
  resting strip is a launcher; the palette takes over centered and dims the
  page. New tab needs a button? No — keyboard only.
- **Deleted:** the whole New Tab row, the footer new-tab `+`, duplicated token
  blocks, unused palette tokens, duplicate tooltip/menupopup rules, repeated
  font declarations, legacy newtab fallbacks, per-element radius overrides.
- **Simplified:** the 247-line CSS specificity-boost parser in the live hook
  became an 87-line `AGENT_SHEET` + `@-moz-document` hook; the template went
  from 1,736 to 1,254 lines while gaining the command palette.
- **Accelerated:** palette changes render in one launch and push live in one
  Marionette call.
- **Automated:** `install.sh` builds the runtime, patches omni.ja, installs the
  theme pipeline and links profiles.

## Uninstall

Remove the files the installer owns:

```bash
rm -rf ~/.local/opt/zen-omarchy
rm -f ~/.local/bin/zen-omarchy ~/.local/bin/zen-omarchy-theme
rm -f ~/.config/omarchy/themed/zen-userchrome.css.tpl ~/.config/omarchy/themed/zen-usercontent.css.tpl
rm -f ~/.config/omarchy/hooks/theme-set.d/zen-reload
rm -f ~/.local/share/applications/zen.desktop
rm -f ~/.local/share/icons/hicolor/scalable/apps/zen-omarchy.svg
```
