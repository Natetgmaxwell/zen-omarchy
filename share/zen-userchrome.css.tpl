/* ==========================================================================
   Omarchy · Zen Browser chrome — "Rail"
   Rendered by `omarchy theme set` from
   ~/.config/omarchy/themed/zen-userchrome.css.tpl
   The rendered copy is symlinked into the Zen profile as chrome/userChrome.css.
   ========================================================================== */
/* 1. Omarchy palette — monospace UI, control fills and spacing from the shell */
:root {
  --om-bg:           {{ background }} !important;
  --om-bg-deep:      {{ darker_background }} !important;
  --om-bg-lift:      {{ lighter_background }} !important;
  --om-fg:           {{ foreground }} !important;
  --om-fg-bright:    {{ bright_foreground }} !important;
  --om-fg-muted:     {{ muted }} !important;
  --om-accent:       {{ accent }} !important;
  --om-blue:         {{ blue }} !important;
  --om-selection:    {{ selection }} !important;
  --om-selection-fg: {{ selection_foreground }} !important;
  /* Omarchy UI is monospace: bar, launcher, menus, controls. */
  --om-font-ui:   monospace !important;
  /* Omarchy surfaces ([bar], [popups], [tooltip] in shell.toml) */
  --om-surface:      var(--om-bg-lift) !important;
  --om-surface-2:    color-mix(in srgb, var(--om-fg) 6%, var(--om-bg-lift)) !important;
  --om-menu-bg:      color-mix(in srgb, var(--om-bg) 95%, transparent) !important;
  --om-selected-bg:  color-mix(in srgb, var(--om-accent) 18%, var(--om-bg-lift)) !important;
  --om-fg-dim:       color-mix(in srgb, var(--om-fg) 78%, var(--om-bg-lift)) !important;
  /* Omarchy [controls] state tokens: 4 / 8 / 18 / 22 % fills */
  --om-field-bg:       color-mix(in srgb, var(--om-fg) 4%, transparent) !important;
  --om-field-bg-hover: color-mix(in srgb, var(--om-fg) 8%, transparent) !important;
  --om-fill:           color-mix(in srgb, var(--om-fg) 4%, transparent) !important;
  --om-fill-hover:     color-mix(in srgb, var(--om-fg) 8%, transparent) !important;
  --om-fill-active:    color-mix(in srgb, var(--om-fg) 20%, transparent) !important;
  /* Hairlines are foreground-alpha like PanelSeparator (0.12). */
  --om-line-soft:   color-mix(in srgb, var(--om-fg) 12%, transparent) !important;
  --om-line:        color-mix(in srgb, var(--om-fg) 26%, transparent) !important;
  --om-line-strong: color-mix(in srgb, var(--om-accent) 60%, transparent) !important;
  --om-edge:       color-mix(in srgb, var(--om-accent) 30%, transparent) !important;
  --om-ease:        140ms cubic-bezier(0.23, 1, 0.32, 1) !important;
}
/* 2. Type — one monospace family for the whole chrome, ligatures off */
:root, :root * { font-family: var(--om-font-ui) !important; font-variant-ligatures: none !important; font-feature-settings: "calt" 0, "liga" 0 !important; }
/* 3. Geometry — Omarchy's desktop is square, flat and shadowless */
:root {
  --zen-border-radius: 0px !important;
  --zen-border-radius-1: 0px !important;
  --zen-border-radius-2: 0px !important;
  --zen-border-radius-4: 0px !important;
  --zen-border-radius-5: 0px !important;
  --zen-border-radius-6: 0px !important;
  --zen-border-radius-8: 0px !important;
  --zen-border-radius-10: 0px !important;
  --zen-border-radius-12: 0px !important;
  --zen-border-radius-14: 0px !important;
  --zen-border-radius-15: 0px !important;
  --zen-border-radius-16: 0px !important;
  --zen-border-radius-18: 0px !important;
  --zen-border-radius-20: 0px !important;
  --zen-border-radius-22: 0px !important;
  --zen-border-radius-24: 0px !important;
  --zen-border-radius-30: 0px !important;
  --zen-border-radius-pill: 0px !important;
  --zen-border-radius-round: 50% !important;
  --zen-squircle-value: 1 !important;
  --border-radius-small: 0px !important;
  --border-radius-medium: 0px !important;
  --border-radius-large: 0px !important;
  --tab-border-radius: 0px !important;
  --toolbarbutton-border-radius: 0px !important;
  --panel-border-radius: 0px !important;
  --popup-border-radius: 0px !important;
  --arrowpanel-menuitem-border-radius: 0px !important;
  --zen-native-inner-radius: 0px !important;
  --zen-big-shadow: none !important;
  --zen-box-shadow-glow: none !important;
  --zen-box-shadow-glow-small: none !important;
  --zen-box-shadow-hairline: none !important;
  --zen-box-shadow-ring: none !important;
}
/* Zen re-declares radii on the toolbox and tab strip. A declaration on the
   element itself beats an inherited !important from :root, so pin these on
   the containers too. */
#navigator-toolbox, #navigator-toolbox *, .zen-library-space-body, .zen-library-space-body *, panel, menupopup {
  --border-radius-small: 0px !important;
  --border-radius-medium: 0px !important;
  --tab-border-radius: 0px !important;
  --toolbarbutton-border-radius: 0px !important;
  --panel-border-radius: 0px !important;
  --popup-border-radius: 0px !important;
  --arrowpanel-menuitem-border-radius: 0px !important;
}
/* --------------------------------------------------------------------------
   4. Dark color-scheme — Zen's workspace inline style can flip chrome to
      light while the surfaces stay dark. Force dark everywhere in chrome so
      light-dark() tokens resolve to their readable dark branch.
   -------------------------------------------------------------------------- */
:root, :root *, #browser, #browser *, panel, menupopup, tooltip, #urlbar, .urlbarView, .zen-library-space-body, .zen-library-space-body * {
  color-scheme: dark !important;
}
/* 5. Zen tokens — tie Zen's generated colours to the Omarchy palette */
:root {
  --zen-primary-color: var(--om-accent) !important;
  --zen-branding-dark: var(--om-bg) !important;
  --zen-branding-paper: var(--om-fg) !important;
  --zen-branding-bg: var(--om-bg) !important;
  --zen-branding-bg-reverse: var(--om-fg-bright) !important;
  --zen-main-browser-background: var(--om-bg) !important;
  --zen-main-browser-background-toolbar: var(--om-surface) !important;
  --zen-themed-toolbar-bg-transparent: var(--om-bg-deep) !important;
  --zen-navigator-toolbox-background: var(--om-surface) !important;
  --zen-toolbar-height: 42px !important;
  --zen-workspace-indicator-height: 42px !important;
  --toolbox-textcolor: var(--om-fg) !important;
  --toolbox-textcolor-inactive: var(--om-fg) !important;
  --toolbar-color: var(--om-fg) !important;
  --toolbar-text-color: var(--om-fg) !important;
  --toolbar-field-color: var(--om-fg) !important;
  --toolbar-color-scheme: dark !important;
  --tab-selected-color-scheme: dark !important;
  /* Derived accent ramps Zen writes inline from the system accent colour */
  --zen-theme-shaded-dark: color-mix(in srgb, var(--om-accent) 52%, var(--om-bg)) !important;
  --zen-theme-shaded: color-mix(in srgb, var(--om-accent) 72%, var(--om-bg)) !important;
  --zen-theme-mid-tone: color-mix(in srgb, var(--om-accent) 84%, var(--om-bg)) !important;
  --zen-theme-tinted-light: var(--om-fg-bright) !important;
  --zen-colors-primary: var(--om-accent) !important;
  --zen-colors-secondary: color-mix(in srgb, var(--om-accent) 35%, var(--om-bg)) !important;
  --zen-colors-tertiary: var(--om-surface) !important;
  --zen-colors-hover-bg: var(--om-fill-hover) !important;
  --zen-colors-primary-foreground: var(--om-fg-bright) !important;
  --zen-colors-border: var(--om-line) !important;
  --zen-colors-border-contrast: var(--om-line-soft) !important;
  --zen-colors-input-bg: var(--om-field-bg) !important;
  --zen-sidebar-themed-icon-fill: var(--om-accent) !important;
  --zen-urlbar-background: var(--om-field-bg) !important;
  --zen-urlbar-view-url-color: var(--om-fg-muted) !important;
  --zen-urlbar-floating-outline-color: var(--om-line) !important;
  --zen-urlbar-floating-shadow: none !important;
  --zen-urlbar-shortcut-shadow: none !important;
  --zen-toolbar-element-bg: var(--om-field-bg) !important;
  --zen-toolbar-element-bg-hover: var(--om-surface-2) !important;
  --toolbarbutton-background-color-hover: var(--om-fill-hover) !important;
  --toolbarbutton-background-color-active: var(--om-fill-active) !important;
  --toolbar-background-color: var(--om-surface) !important;
  --zen-tabs-dimmed-text-color: var(--om-fg-dim) !important;
  --tab-background-color-hover: var(--om-fill-hover) !important;
  --tab-background-color-selected: var(--om-selected-bg) !important;
  --tab-text-color: var(--om-fg) !important;
  --tab-text-color-hover: var(--om-fg-bright) !important;
  --tab-text-color-selected: var(--om-fg-bright) !important;
  --tab-box-shadow-selected: none !important;
  --zen-browser-content-background: var(--om-bg-deep) !important;
  --zen-browser-toolbar-text-color: var(--om-fg) !important;
  --zen-input-border-color: var(--om-line) !important;
  --zen-appcontent-border: 1px solid var(--om-line-soft) !important;
  --zen-dialog-background: var(--om-menu-bg) !important;
  --zen-dialog-border-color: var(--om-line) !important;
  --zen-settings-background: var(--om-bg) !important;
  --zen-settings-text-color: var(--om-fg) !important;
  --zen-settings-separator-color: var(--om-line-soft) !important;
  --zen-panel-translucent-background: var(--om-menu-bg) !important;
  --zen-glance-browser-background: var(--om-bg) !important;
  --zen-preferences-button-background: var(--om-bg-lift) !important;
  --zen-library-tab-toggle-background: var(--om-bg-lift) !important;
  --zen-library-tab-toggle-background-hover: var(--om-fill-hover) !important;
  --zen-library-media-preview-panel-background: var(--om-menu-bg) !important;
  --zen-sidebar-notification-bg: var(--om-menu-bg) !important;
  --arrowpanel-background: var(--om-menu-bg) !important;
  --arrowpanel-color: var(--om-fg) !important;
  --arrowpanel-border-color: var(--om-line-strong) !important;
  --panel-background: var(--om-menu-bg) !important;
  --panel-background-color: var(--om-menu-bg) !important;
  --panel-color: var(--om-fg) !important;
  --panel-border-color: var(--om-line) !important;
  --panel-separator-color: var(--om-line-soft) !important;
  --panel-item-hover-bgcolor: var(--om-fill-hover) !important;
  --panel-item-active-bgcolor: var(--om-fill-active) !important;
  --urlbar-box-hover-bgcolor: var(--om-fill-hover) !important;
  --urlbar-box-active-bgcolor: var(--om-fill-active) !important;
  --urlbarview-background-color-hover: var(--om-fill-hover) !important;
  --urlbarview-separator-color: var(--om-line-soft) !important;
  --focus-outline-color: var(--om-accent) !important;
  /* Mozilla promo cards (app-menu sync row, update banners) */
  --promo-background-color: var(--om-bg-lift) !important;
  --promo-background-color-vibrant: var(--om-bg-lift) !important;
  --promo-message-text-color: var(--om-fg) !important;
  --promo-message-text-color-vibrant: var(--om-fg) !important;
  --promo-border-color: var(--om-line) !important;
  --promo-border-radius: 0px !important;
  --promo-light-background: var(--om-bg-lift) !important;
  --promo-dark-background: var(--om-bg-lift) !important;
  --promo-light-text: var(--om-fg) !important;
  --promo-dark-text: var(--om-fg) !important;
  --promo-light-icon-border: var(--om-line) !important;
  --promo-dark-icon-border: var(--om-line) !important;
}
/* Denser omnibox rows, square inner chrome */
.urlbar, #urlbar { --urlbarview-row-min-height: 42px !important; --urlbar-inner-border-radius: 0px !important; --urlbar-icon-border-radius: 0px !important; }
/* 6. Base chrome surfaces — lifted sidebar on a deep canvas, framed page */
#main-window, #browser, #navigator-toolbox, #browser .browserSidebarContainer, zen-workspace { color: var(--om-fg) !important; }
/* The workspace rewrites these tokens inline with Zen's generated accent;
   win them back on the element that carries the inline style. */
zen-workspace {
  --toolbox-textcolor: var(--om-fg) !important;
  --toolbox-textcolor-inactive: var(--om-fg) !important;
  --toolbox-text-color-current: var(--om-fg) !important;
  --toolbar-color: var(--om-fg) !important;
  --toolbar-text-color: var(--om-fg) !important;
  --toolbar-field-color: var(--om-fg) !important;
  --tab-text-color: var(--om-fg) !important;
  --tab-text-color-hover: var(--om-fg-bright) !important;
  --tab-text-color-selected: var(--om-fg-bright) !important;
  --zen-tabs-dimmed-text-color: var(--om-fg-dim) !important;
  --tab-background-color-hover: var(--om-fill-hover) !important;
  --tab-background-color-selected: var(--om-selected-bg) !important;
  --tab-box-shadow-selected: none !important;
  --zen-primary-color: var(--om-accent) !important;
  --zen-theme-shaded-dark: color-mix(in srgb, var(--om-accent) 52%, var(--om-bg)) !important;
  --zen-theme-shaded: color-mix(in srgb, var(--om-accent) 72%, var(--om-bg)) !important;
  --zen-theme-mid-tone: color-mix(in srgb, var(--om-accent) 84%, var(--om-bg)) !important;
  --zen-theme-tinted-light: var(--om-fg-bright) !important;
}
#main-window #zen-main-app-wrapper, #browser { background-color: var(--om-bg-deep) !important; }
/* Canvas — flat ink surface instead of Zen's generated gradient */
.zen-browser-generic-background::after, .zen-browser-generic-background::before { background: var(--om-bg-deep) !important; }
.zen-browser-generic-background::after { opacity: 1 !important; }
.zen-browser-generic-background::before { opacity: 0 !important; }
/* Sidebar — a single lifted rail with a crisp accent hairline edge */
#navigator-toolbox {
  background-color: var(--om-surface) !important;
  border-inline-end: 1px solid var(--om-edge) !important;
  box-shadow: none !important;
  counter-reset: om-tabs !important;
}
:root[zen-right-side="true"] #navigator-toolbox { border-inline-end: 0 !important; border-inline-start: 1px solid var(--om-edge) !important; }
#nav-bar { background-color: transparent !important; }
/* Let the toolbox border be the only visible seam; the splitter stays a
   wide invisible grab target with a quiet accent flash on hover. */
#zen-sidebar-splitter { background-color: transparent !important; transition: background-color var(--om-ease) !important; }
#zen-sidebar-splitter:hover { background-color: var(--om-edge) !important; }
#zen-appcontent-navbar-container { background-color: var(--om-surface) !important; border-bottom: 1px solid var(--om-line-soft) !important; }
/* Content — the page sits in a square frame on a deep ink gutter */
#zen-appcontent-wrapper { background-color: var(--om-bg-deep) !important; }
#zen-tabbox-wrapper { position: relative !important; margin: 10px !important; }
#zen-tabbox-wrapper::after {
  content: "" !important;
  position: absolute !important;
  inset: 0 !important;
  z-index: 10 !important;
  pointer-events: none !important;
  background:
    linear-gradient(var(--om-accent), var(--om-accent)) left top / 12px 1px no-repeat,
    linear-gradient(var(--om-accent), var(--om-accent)) left top / 1px 12px no-repeat,
    linear-gradient(var(--om-accent), var(--om-accent)) right bottom / 12px 1px no-repeat,
    linear-gradient(var(--om-accent), var(--om-accent)) right bottom / 1px 12px no-repeat !important;
  opacity: 0.85 !important;
  transition: opacity var(--om-ease) !important;
}
:root:has(#urlbar[breakout-extend]) #zen-tabbox-wrapper::after { opacity: 0.18 !important; }
:root[inDOMFullscreen] #zen-tabbox-wrapper, :root[sizemode="fullscreen"] #zen-tabbox-wrapper { margin: 0 !important; }
:root[inDOMFullscreen] #zen-tabbox-wrapper::after, :root[sizemode="fullscreen"] #zen-tabbox-wrapper::after { display: none !important; }
#tabbrowser-tabpanels { background-color: transparent !important; }
.browserSidebarContainer:not(.zen-glance-overlay) {
  box-shadow: none !important;
  background-color: var(--om-bg) !important;
  outline: 1px solid var(--om-edge) !important;
  outline-offset: -1px !important;
}
:root[inDOMFullscreen] .browserSidebarContainer, :root[sizemode="fullscreen"] .browserSidebarContainer { outline: none !important; }
.browserSidebarContainer:not(.zen-glance-overlay) > .browserContainer, .browserSidebarContainer:not(.zen-glance-overlay) > browser {
  box-shadow: none !important;
}
/* 7. Command deck — 28px Omarchy controls on a 4px rhythm */
#zen-sidebar-top-buttons {
  --zen-toolbar-height: 36px !important;
  height: 36px !important;
  min-height: 36px !important;
  max-height: 36px !important;
  flex: 0 0 36px !important;
  margin: 0 !important;
  padding: 0 5px !important;
  align-items: center !important;
  justify-content: flex-start !important;
}
#zen-sidebar-top-buttons-customization-target { gap: 2px !important; align-items: center !important; }
#zen-sidebar-top-buttons .toolbarbutton-1, #zen-sidebar-top-buttons-customization-target > .toolbarbutton-1, #nav-bar .toolbarbutton-1 {
  width: 28px !important;
  height: 28px !important;
  min-width: 28px !important;
  min-height: 28px !important;
  margin: 0 !important;
  padding: 0 !important;
  box-sizing: border-box !important;
  border: 1px solid transparent !important;
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
  transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
}
#zen-sidebar-top-buttons .toolbarbutton-1:hover, #zen-sidebar-top-buttons-customization-target > .toolbarbutton-1:hover, #nav-bar .toolbarbutton-1:hover {
  background-color: var(--om-fill-hover) !important;
  border-color: var(--om-line) !important;
  color: var(--om-fg-bright) !important;
}
#zen-sidebar-top-buttons .toolbarbutton-1:active, #zen-sidebar-top-buttons-customization-target > .toolbarbutton-1:active, #nav-bar .toolbarbutton-1:active {
  background-color: var(--om-fill-active) !important;
  color: var(--om-fg-bright) !important;
}
#zen-sidebar-top-buttons .toolbarbutton-1:is([open], [checked], [panelopen]), #zen-sidebar-top-buttons-customization-target > .toolbarbutton-1:is([open], [checked], [panelopen]) {
  background-color: var(--om-selected-bg) !important;
  border-color: var(--om-line) !important;
  color: var(--om-accent) !important;
}
#zen-sidebar-top-buttons toolbarbutton .toolbarbutton-icon, #zen-sidebar-top-buttons .toolbarbutton-badge-stack, #nav-bar toolbarbutton .toolbarbutton-icon {
  color: inherit !important;
  fill: currentColor !important;
}
#zen-sidebar-top-buttons-customization-target > toolbarbutton:not([disabled="true"]):not(#stop-reload-button) { color: var(--om-fg) !important; }
#zen-sidebar-top-buttons-customization-target > toolbarbutton[disabled="true"] { color: var(--om-fg-muted) !important; opacity: 0.45 !important; }
#zen-sidebar-top-buttons-customization-target > #stop-reload-button > toolbarbutton:not([disabled="true"]) { color: var(--om-fg) !important; }
#zen-sidebar-top-buttons-separator {
  height: 1px !important;
  min-height: 1px !important;
  margin: 0 8px !important;
  align-self: center !important;
  background-color: var(--om-line-soft) !important;
  pointer-events: none !important;
}
#nav-bar {
  --zen-toolbar-height: 42px !important;
  position: relative !important;
  height: 42px !important;
  min-height: 42px !important;
  max-height: 42px !important;
  flex: 0 0 42px !important;
  padding: 0 4px 6px !important;
}
#nav-bar::after {
  content: "" !important;
  position: absolute !important;
  left: -5px !important;
  right: -5px !important;
  bottom: 0 !important;
  height: 1px !important;
  background-color: var(--om-line-soft) !important;
  pointer-events: none !important;
}
#nav-bar #urlbar-container:has(#urlbar:not([breakout-extend])) { height: 34px !important; min-height: 34px !important; max-height: 34px !important; }
#urlbar:not([breakout-extend]) { height: 34px !important; --urlbar-height: 32px !important; --urlbar-container-height: 34px !important; }
/* 8. Workspace bar — a real space switcher, not a floating word */
.zen-current-workspace-indicator {
  --zen-workspace-indicator-height: 42px !important;
  height: 42px !important;
  min-height: 42px !important;
  max-height: 42px !important;
  padding: 0 8px 0 12px !important;
  gap: 10px !important;
  color: var(--om-accent) !important;
  border-bottom: 1px solid var(--om-line-soft) !important;
  transition: background-color var(--om-ease) !important;
}
.zen-current-workspace-indicator::before {
  background: transparent !important;
  top: 4px !important;
  left: 4px !important;
  width: calc(100% - 8px) !important;
  height: calc(100% - 8px) !important;
}
.zen-current-workspace-indicator:hover::before, .zen-current-workspace-indicator[open="true"]::before { background: var(--om-fill-hover) !important; }
.zen-current-workspace-indicator-stack {
  display: flex !important;
  align-items: center !important;
  justify-content: center !important;
  width: 20px !important;
  height: 20px !important;
  min-width: 20px !important;
  margin: 0 !important;
  box-sizing: border-box !important;
  background-color: var(--om-fill) !important;
  border: 1px solid var(--om-line) !important;
  color: var(--om-accent) !important;
  -moz-context-properties: fill, fill-opacity !important;
  transition: background-color var(--om-ease), border-color var(--om-ease) !important;
}
.zen-current-workspace-indicator:hover .zen-current-workspace-indicator-stack {
  background-color: var(--om-fill-hover) !important;
  border-color: var(--om-line-strong) !important;
}
.zen-current-workspace-indicator-chevron {
  display: flex !important;
  opacity: 1 !important;
  width: 11px !important;
  height: 11px !important;
  padding: 0 !important;
  margin: 0 !important;
  fill: currentColor !important;
  fill-opacity: 1 !important;
  -moz-context-properties: fill, fill-opacity !important;
}
.zen-current-workspace-indicator-stack:has(.zen-current-workspace-indicator-icon:not([no-icon="true"])) .zen-current-workspace-indicator-chevron {
  display: none !important;
}
.zen-current-workspace-indicator-name {
  color: var(--om-accent) !important;
  opacity: 1 !important;
  font-size: 10px !important;
  font-weight: 700 !important;
  line-height: 1 !important;
  letter-spacing: 0.14em !important;
  text-transform: uppercase !important;
}
.zen-current-workspace-indicator:hover .zen-current-workspace-indicator-name, .zen-current-workspace-indicator[open="true"] .zen-current-workspace-indicator-name {
  color: var(--om-fg-bright) !important;
}
.zen-current-workspace-indicator-icon { color: var(--om-accent) !important; fill: var(--om-accent) !important; }
.zen-workspaces-actions {
  width: 24px !important;
  height: 24px !important;
  min-width: 24px !important;
  min-height: 24px !important;
  padding: 0 !important;
  margin-inline-start: auto !important;
  display: flex !important;
  align-items: center !important;
  justify-content: center !important;
  visibility: visible !important;
  opacity: 1 !important;
  pointer-events: auto !important;
  color: var(--om-fg-muted) !important;
  transition: background-color var(--om-ease), color var(--om-ease) !important;
}
.zen-workspaces-actions:hover, .zen-workspaces-actions[open="true"] {
  background-color: var(--om-fill-hover) !important;
  color: var(--om-fg-bright) !important;
}
.zen-workspaces-actions .toolbarbutton-icon {
  width: 24px !important;
  height: 24px !important;
  margin: 0 !important;
  color: inherit !important;
  fill: currentColor !important;
  -moz-context-properties: fill, fill-opacity !important;
}
/* 9. Pinned shelf — two-column tiles with crisp favicons and monogram fallback */
.zen-workspace-pinned-tabs-section:not(:has(> .tabbrowser-tab)) { display: none !important; }
:root[zen-sidebar-expanded="true"] zen-workspace:not([collapsedpinnedtabs]) .zen-workspace-pinned-tabs-section:has(> .tabbrowser-tab) {
  display: grid !important;
  grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
  column-gap: 6px !important;
  row-gap: 6px !important;
  align-content: start !important;
  align-items: stretch !important;
  padding: 28px 10px 10px !important;
  margin: 0 !important;
  width: 100% !important;
  min-width: 100% !important;
  max-width: 100% !important;
  box-sizing: border-box !important;
  position: relative !important;
  border-bottom: 1px solid var(--om-line-soft) !important;
  counter-reset: om-pinned !important;
  &::before {
    content: "PINNED" !important;
    position: absolute !important;
    top: 9px !important;
    left: 12px !important;
    font-size: 9px !important;
    font-weight: 700 !important;
    letter-spacing: 0.14em !important;
    color: var(--om-fg-muted) !important;
    pointer-events: none !important;
  }
  &::after {
    content: counter(om-pinned, decimal-leading-zero) !important;
    position: absolute !important;
    top: 8px !important;
    right: 12px !important;
    font-size: 10px !important;
    font-weight: 700 !important;
    letter-spacing: 0.04em !important;
    color: var(--om-accent) !important;
    pointer-events: none !important;
  }
  > .pinned-tabs-container-separator, > .space-fake-collapsible-start { display: none !important; }
  > .tabbrowser-tab {
    counter-increment: om-tabs 1 om-pinned 1 !important;
    display: flex !important;
    flex-direction: column !important;
    width: 100% !important;
    min-width: 0 !important;
    max-width: 100% !important;
    min-height: 30px !important;
    height: 30px !important;
    margin: 0 !important;
    padding: 0 !important;
    overflow: hidden !important;
    box-sizing: border-box !important;
    background-color: var(--om-fill) !important;
    border: 1px solid var(--om-line) !important;
    transition: background-color var(--om-ease), border-color var(--om-ease) !important;
    &:hover { background-color: var(--om-fill-hover) !important; border-color: var(--om-line-strong) !important; }
    &:is([selected], [visuallyselected]) {
      background-color: var(--om-selected-bg) !important;
      border-color: var(--om-accent) !important;
      box-shadow: inset 2px 0 0 0 var(--om-accent) !important;
    }
    > .tab-stack {
      flex: 1 1 auto !important;
      width: 100% !important;
      height: 100% !important;
      min-height: 0 !important;
      display: grid !important;
    }
    .tab-background { display: none !important; }
    .tab-content {
      display: flex !important;
      align-items: center !important;
      width: 100% !important;
      height: 100% !important;
      padding: 0 7px !important;
      box-sizing: border-box !important;
      overflow: hidden !important;
    }
    .tab-icon-stack {
      position: relative !important;
      top: auto !important;
      left: auto !important;
      transform: none !important;
      display: flex !important;
      align-items: center !important;
      justify-content: center !important;
      width: 16px !important;
      min-width: 16px !important;
      height: 16px !important;
      margin: 0 6px 0 0 !important;
      &:has(.tab-icon-image:is([src=""], :not([src])))::after {
        content: "" !important;
        position: absolute !important;
        left: 50% !important;
        top: 50% !important;
        width: 16px !important;
        height: 16px !important;
        background: var(--om-fill) !important;
        border: 1px solid var(--om-line) !important;
        box-sizing: border-box !important;
        transform: translate(-50%, -50%) !important;
      }
    }
    .tab-icon-image {
      display: block !important;
      width: 16px !important;
      height: 16px !important;
      margin: 0 !important;
      object-fit: contain !important;
      opacity: 1 !important;
      &:is([src=""], :not([src])) {
        visibility: hidden !important;
        opacity: 0 !important;
        background: transparent !important;
        border: 0 !important;
      }
    }
    .tab-label-container {
      display: flex !important;
      flex-direction: column !important;
      flex: 1 1 auto !important;
      align-items: flex-start !important;
      justify-content: center !important;
      min-width: 0 !important;
      height: auto !important;
      overflow: hidden !important;
      margin: 0 !important;
    }
    .tab-label {
      display: block !important;
      max-width: 100% !important;
      overflow: hidden !important;
      text-overflow: ellipsis !important;
      white-space: nowrap !important;
      font-size: 11px !important;
      font-weight: 500 !important;
      line-height: 1.2 !important;
      letter-spacing: -0.01em !important;
      color: var(--om-fg-dim) !important;
    }
    &:is([selected], [visuallyselected]) .tab-label { color: var(--om-fg-bright) !important; font-weight: 600 !important; }
    &:has(.tab-icon-image:is([src=""], :not([src])))::before {
      content: attr(label) !important;
      position: absolute !important;
      left: calc(16px - 0.5ch) !important;
      top: 50% !important;
      transform: translateY(-50%) !important;
      display: block !important;
      width: 1ch !important;
      height: 16px !important;
      line-height: 15px !important;
      overflow: hidden !important;
      white-space: nowrap !important;
      text-transform: uppercase !important;
      font-size: 10px !important;
      font-weight: 700 !important;
      letter-spacing: 0 !important;
      color: var(--om-accent) !important;
      pointer-events: none !important;
      z-index: 3 !important;
    }
    &:is([selected], [visuallyselected]):has(.tab-icon-image:is([src=""], :not([src])))::before { color: var(--om-fg-bright) !important; }
    :is(.tab-close-button, .tab-reset-pin-button, .tab-reset-button, .tab-audio-button, .zen-tab-sublabel, .tab-note-icon) { display: none !important; }
  }
}
/* 10. Keyboard-only new tab — no button, no row; tabs start under the shelf */
:root[zen-sidebar-expanded="true"] .zen-workspace-normal-tabs-section {
  padding: 8px 10px 10px !important;
  width: 100% !important;
  box-sizing: border-box !important;
}
.zen-workspace-normal-tabs-section > #tabbrowser-arrowscrollbox-periphery { display: none !important; }
/* 11. Tabs — full-width rows, crisp labels, clear selection and motion */
:root, #tabbrowser-tabs, .zen-workspace-tabs-section, .tabbrowser-tab, #tabbrowser-arrowscrollbox, zen-workspace {
  --tab-min-height: 32px !important;
  --tab-label-line-height: 1.3 !important;
  --tab-margin-block: 2px !important;
}
.zen-workspace-normal-tabs-section .tabbrowser-tab { width: 100% !important; min-width: 0 !important; max-width: 100% !important; }
.tabbrowser-tab { min-height: 36px !important; font-size: 12px !important; }
.tabbrowser-tab > .tab-stack { width: 100% !important; }
.tabbrowser-tab .tab-background {
  background-color: transparent !important;
  width: 100% !important;
  margin: 2px 0 !important;
  box-shadow: none !important;
  transition: background-color var(--om-ease), box-shadow var(--om-ease) !important;
}
.zen-workspace-normal-tabs-section .tabbrowser-tab:hover:not([selected], [visuallyselected]) .tab-background {
  background-color: var(--om-fill-hover) !important;
}
.zen-workspace-normal-tabs-section .tabbrowser-tab:is([selected], [visuallyselected]) .tab-background, .zen-workspace-normal-tabs-section .tabbrowser-tab[multiselected] .tab-background {
  background-color: var(--om-selected-bg) !important;
  box-shadow: inset 2px 0 0 0 var(--om-accent), inset 0 0 0 1px var(--om-line-soft) !important;
}
.zen-workspace-normal-tabs-section .tabbrowser-tab:is([selected], [visuallyselected]):hover .tab-background {
  background-color: var(--om-selected-bg) !important;
}
.tabbrowser-tab .tab-content { padding: 0 2px 0 4px !important; align-items: center !important; }
.tabbrowser-tab .tab-icon-stack { position: relative !important; justify-content: center !important; }
.tabbrowser-tab .tab-icon-image {
  display: block !important;
  object-fit: contain !important;
  opacity: 0.82 !important;
  transition: opacity var(--om-ease) !important;
}
.tabbrowser-tab:hover .tab-icon-image, .tabbrowser-tab:is([selected], [visuallyselected]) .tab-icon-image { opacity: 1 !important; }
.tab-icon-image:is([src=""], :not([src])) {
  visibility: hidden !important;
  opacity: 0 !important;
  background: transparent !important;
  border: 0 !important;
}
.tab-icon-stack:has(.tab-icon-image:is([src=""], :not([src])))::after {
  content: "" !important;
  position: absolute !important;
  left: 11.3px !important;
  top: 50% !important;
  width: 16px !important;
  height: 16px !important;
  background: var(--om-fill) !important;
  border: 1px solid var(--om-line) !important;
  box-sizing: border-box !important;
  transform: translate(-50%, -50%) !important;
  transition: border-color var(--om-ease), background-color var(--om-ease) !important;
}
.tabbrowser-tab:has(.tab-icon-image:is([src=""], :not([src])))::before {
  content: attr(label) !important;
  position: absolute !important;
  left: calc(15.3px - 0.5ch) !important;
  top: 50% !important;
  transform: translateY(-50%) !important;
  display: block !important;
  width: 1ch !important;
  height: 16px !important;
  line-height: 15px !important;
  overflow: hidden !important;
  white-space: nowrap !important;
  text-transform: uppercase !important;
  font-size: 10px !important;
  font-weight: 700 !important;
  letter-spacing: 0 !important;
  color: var(--om-fg-muted) !important;
  pointer-events: none !important;
  z-index: 3 !important;
  transition: color var(--om-ease) !important;
}
.tabbrowser-tab:hover:has(.tab-icon-image:is([src=""], :not([src])))::before, .tabbrowser-tab:is([selected], [visuallyselected]):has(.tab-icon-image:is([src=""], :not([src])))::before {
  color: var(--om-accent) !important;
}
.tabbrowser-tab:hover .tab-icon-stack:has(.tab-icon-image:is([src=""], :not([src])))::after, .tabbrowser-tab:is([selected], [visuallyselected]) .tab-icon-stack:has(.tab-icon-image:is([src=""], :not([src])))::after {
  border-color: var(--om-line-strong) !important;
  background-color: var(--om-fill-hover) !important;
}
.tabbrowser-tab .tab-label-container {
  display: flex !important;
  flex-direction: column !important;
  min-width: 0 !important;
  overflow: hidden !important;
  align-items: flex-start !important;
  justify-content: center !important;
  height: 100% !important;
}
.tabbrowser-tab .tab-label {
  display: block !important;
  max-width: 100% !important;
  overflow: hidden !important;
  text-overflow: ellipsis !important;
  white-space: nowrap !important;
  font-size: 12px !important;
  font-weight: 400 !important;
  line-height: 1.3 !important;
  letter-spacing: -0.01em !important;
  color: var(--om-fg-dim) !important;
  text-shadow: none !important;
  transition: color var(--om-ease), transform 100ms ease !important;
}
.tabbrowser-tab:hover .tab-label { color: var(--om-fg) !important; }
.tabbrowser-tab:is([selected], [visuallyselected]) .tab-label { color: var(--om-fg-bright) !important; font-weight: 500 !important; }
.tabbrowser-tab[zen-empty-tab] { display: none !important; }
.zen-tab-sublabel { font-size: 9.5px !important; letter-spacing: 0.03em !important; color: var(--om-fg-muted) !important; }
/* Close affordance: roomy 24px hit area, shown on hover / selection only */
.tabbrowser-tab .tab-close-button {
  display: block !important;
  width: 22px !important;
  height: 22px !important;
  min-width: 22px !important;
  padding: 0 !important;
  margin: 0 1px 0 0 !important;
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
  opacity: 0 !important;
  visibility: visible !important;
  --zen-tab-button-line-length: 8px !important;
  transition: background-color var(--om-ease), color var(--om-ease), opacity var(--om-ease) !important;
}
.tabbrowser-tab:hover .tab-close-button, .tabbrowser-tab:is([selected], [visuallyselected]) .tab-close-button {
  opacity: 1 !important;
  color: var(--om-fg) !important;
}
.tabbrowser-tab .tab-close-button:hover { background-color: var(--om-fill-active) !important; color: var(--om-fg-bright) !important; }
.tabbrowser-tab .tab-audio-button { color: var(--om-accent) !important; fill: currentColor !important; }
.tabbrowser-tab[soundplaying] .tab-label, .tabbrowser-tab[muted] .tab-label { color: var(--om-fg) !important; }
/* Scroll-to-selected-tab chip — square mono instrument chip */
.zen-workspace-scroll-to-tab {
  background-color: var(--om-menu-bg) !important;
  border: 1px solid var(--om-accent) !important;
  box-shadow: none !important;
  color: var(--om-fg-bright) !important;
  padding: 5px 8px !important;
  gap: 5px !important;
  font-size: 9.5px !important;
  font-weight: 600 !important;
  letter-spacing: 0.08em !important;
  text-transform: uppercase !important;
}
.zen-workspace-scroll-to-tab:hover { background-color: var(--om-bg-lift) !important; }
.zen-workspace-scroll-to-tab-icon, .zen-workspace-scroll-to-tab-arrow {
  color: var(--om-accent) !important;
  fill: currentColor !important;
  -moz-context-properties: fill, fill-opacity !important;
}
/* Sidebar separators follow the theme instead of Zen's white alpha */
#navigator-toolbox toolbarseparator { background-color: var(--om-line-soft) !important; }
/* 12. Footer — a status rail with live tab count */
#zen-sidebar-foot-buttons {
  display: flex !important;
  align-items: center !important;
  justify-content: flex-start !important;
  gap: 0 !important;
  height: 34px !important;
  min-height: 34px !important;
  max-height: 34px !important;
  margin: 0 -5px !important;
  width: calc(100% + 10px) !important;
  padding: 0 10px !important;
  border-top: 1px solid var(--om-line-soft) !important;
  background-color: transparent !important;
  box-sizing: border-box !important;
}
#zen-sidebar-foot-buttons::before {
  content: "TABS " counter(om-tabs, decimal-leading-zero) !important;
  order: 1 !important;
  margin-inline-start: 8px !important;
  font-size: 9px !important;
  font-weight: 700 !important;
  letter-spacing: 0.14em !important;
  color: var(--om-accent) !important;
  pointer-events: none !important;
}
#zen-sidebar-foot-buttons::after {
  content: "CTRL T" !important;
  order: 2 !important;
  margin-inline-start: auto !important;
  margin-inline-end: 0 !important;
  font-size: 9px !important;
  font-weight: 700 !important;
  letter-spacing: 0.10em !important;
  color: var(--om-fg-muted) !important;
  pointer-events: none !important;
}
zen-workspace[active] .tabbrowser-tab:not([zen-empty-tab]) { counter-increment: om-tabs 1 !important; }
:root:not([zen-sidebar-expanded="true"]) #zen-sidebar-foot-buttons::before, :root:not([zen-sidebar-expanded="true"]) #zen-sidebar-foot-buttons::after {
  display: none !important;
}
#zen-library-button { order: 0 !important; }
#zen-workspaces-button { order: 3 !important; }
#zen-create-new-button { display: none !important; }
#zen-sidebar-foot-buttons > .toolbarbutton-1 {
  width: 26px !important;
  height: 26px !important;
  min-width: 26px !important;
  min-height: 26px !important;
  padding: 0 !important;
  margin: 0 !important;
  box-sizing: border-box !important;
  border: 1px solid transparent !important;
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
  transition: background-color var(--om-ease), color var(--om-ease) !important;
}
#zen-sidebar-foot-buttons > .toolbarbutton-1:hover {
  background-color: var(--om-fill-hover) !important;
  border-color: var(--om-line) !important;
  color: var(--om-fg-bright) !important;
}
#zen-sidebar-foot-buttons > .toolbarbutton-1:is([open], [checked], [panelopen]) {
  background-color: var(--om-selected-bg) !important;
  border-color: var(--om-line) !important;
  color: var(--om-accent) !important;
}
#zen-sidebar-foot-buttons > .toolbarbutton-1 .toolbarbutton-icon, #zen-sidebar-foot-buttons .toolbarbutton-badge-stack {
  color: inherit !important;
  fill: currentColor !important;
  -moz-context-properties: fill, fill-opacity !important;
}
#library-button-badge {
  background-color: var(--om-accent) !important;
  color: var(--om-bg-deep) !important;
  font-size: 9px !important;
  font-weight: 700 !important;
}
/* 13. Omnibox — lifted field, hairline border, accent focus rail */
#urlbar .urlbar-background { transition: background-color var(--om-ease), border-color var(--om-ease), box-shadow var(--om-ease) !important; }
#urlbar:not([breakout-extend]) .urlbar-background, #searchbar {
  background-color: var(--om-field-bg) !important;
  border: 1px solid var(--om-line) !important;
  outline: none !important;
  box-shadow: none !important;
}
#urlbar:not([breakout-extend]):hover .urlbar-background {
  background-color: var(--om-field-bg-hover) !important;
  border-color: var(--om-line-strong) !important;
}
#urlbar:not([breakout-extend]):focus-within .urlbar-background {
  background-color: var(--om-field-bg-hover) !important;
  border-color: var(--om-accent) !important;
  box-shadow: inset 2px 0 0 0 var(--om-accent) !important;
}
#urlbar[breakout-extend] .urlbar-background {
  border: 2px solid transparent !important;
  outline: none !important;
  box-shadow: none !important;
  background:
    linear-gradient(var(--om-menu-bg), var(--om-menu-bg)) padding-box,
    linear-gradient(105deg,
      color-mix(in srgb, var(--om-fg) 78%, transparent),
      color-mix(in srgb, var(--om-accent) 55%, transparent) 38%,
      color-mix(in srgb, var(--om-blue) 65%, transparent) 62%,
      color-mix(in srgb, var(--om-fg) 78%, transparent)) border-box !important;
}
#urlbar[breakout-extend] { box-shadow: none !important; --urlbar-container-height: 54px !important; --urlbar-margin-inline: 10px !important; }
/* Command palette mode — the page recedes, a centered prompt takes over */
#zen-tabbox-wrapper { transition: filter var(--om-ease) !important; }
#zen-sidebar-top-buttons, #titlebar { transition: opacity var(--om-ease) !important; }
:root:has(#urlbar[breakout-extend]) #zen-tabbox-wrapper { filter: brightness(0.45) saturate(0.78) !important; }
:root:has(#urlbar[breakout-extend]) #zen-sidebar-top-buttons, :root:has(#urlbar[breakout-extend]) #titlebar { opacity: 0.35 !important; }
#nav-bar #urlbar-container { position: relative !important; }
#nav-bar #urlbar-container:has(#urlbar:not([breakout-extend]))::after { content: none !important; }
#nav-bar #urlbar-container[breakout="true"]:has(#urlbar[zen-floating-urlbar="true"]) { background-color: transparent !important; }
#nav-bar #urlbar-container[breakout="true"]:has(#urlbar[zen-floating-urlbar="true"])::after {
  content: "COMMAND MODE" !important;
  position: absolute !important;
  inset-inline: 0 !important;
  top: 50% !important;
  transform: translateY(-50%) !important;
  text-align: center !important;
  font-size: 9px !important;
  font-weight: 700 !important;
  letter-spacing: 0.18em !important;
  color: var(--om-accent) !important;
  opacity: 0.9 !important;
  pointer-events: none !important;
}
#urlbar[open][zen-floating-urlbar="true"] {
  width: 860px !important;
  max-width: calc(100vw - 96px) !important;
  min-width: 0 !important;
  top: 22vh !important;
}
#urlbar .urlbar-input {
  color: var(--om-fg-bright) !important;
  font-size: 12px !important;
  font-weight: 500 !important;
  letter-spacing: -0.01em !important;
  caret-color: var(--om-accent) !important;
}
#urlbar[breakout-extend] .urlbar-input { font-size: 14px !important; }
#urlbar .urlbar-input::placeholder { color: var(--om-fg-muted) !important; opacity: 1 !important; }
#urlbar .urlbar-page-action, #urlbar #identity-box, #urlbar #tracking-protection-icon-container, #urlbar #zen-copy-url-button {
  color: var(--om-fg-muted) !important;
  transition: background-color var(--om-ease), color var(--om-ease) !important;
}
#urlbar .urlbar-page-action:hover, #urlbar #identity-box:hover, #urlbar #tracking-protection-icon-container:hover, #urlbar #zen-copy-url-button:hover {
  color: var(--om-fg-bright) !important;
  background-color: var(--om-fill-hover) !important;
}
#urlbar .urlbar-icon { fill: currentColor !important; fill-opacity: 1 !important; }
#identity-box.chromeUI:not([pageproxystate="invalid"]) #identity-icon-box, #identity-icon-box {
  background: transparent !important;
  color: inherit !important;
}
#urlbar .urlbar-input-box { padding-inline: 4px !important; }
.urlbarView { color: var(--om-fg) !important; background-color: transparent !important; padding: 6px 0 8px !important; }
.urlbarView-row { color: var(--om-fg) !important; border-block-color: transparent !important; transition: background-color var(--om-ease) !important; }
.urlbarView-row:hover { background-color: var(--om-fill-hover) !important; }
.urlbarView-row[selected] { background-color: var(--om-selected-bg) !important; box-shadow: inset 2px 0 0 0 var(--om-accent) !important; }
.urlbarView-row[selected] *, .urlbarView-row[selected] .urlbarView-title-separator::before { color: var(--om-fg-bright) !important; }
.urlbarView-title {
  font-size: 13px !important;
  font-weight: 500 !important;
  letter-spacing: -0.01em !important;
  color: var(--om-fg) !important;
}
.urlbarView-row[selected] .urlbarView-title { color: var(--om-fg-bright) !important; }
.urlbarView-url { font-size: 10.5px !important; letter-spacing: 0.01em !important; color: var(--om-fg-muted) !important; }
.urlbarView-row[selected] .urlbarView-url, .urlbarView-row[selected] .urlbarView-title-separator::before { color: var(--om-fg) !important; }
.urlbarView-title-separator::before { color: var(--om-fg-muted) !important; }
.urlbarView-action {
  font-size: 9.5px !important;
  font-weight: 600 !important;
  letter-spacing: 0.06em !important;
  text-transform: uppercase !important;
  color: var(--om-fg-muted) !important;
}
.urlbarView-prettyName, .urlbarView-tabGroup, .urlbarView-shortcutContent {
  background-color: var(--om-fill) !important;
  color: var(--om-fg-muted) !important;
  box-shadow: none !important;
  font-size: 9.5px !important;
  font-weight: 600 !important;
  letter-spacing: 0.05em !important;
  text-transform: uppercase !important;
}
.urlbarView-row[selected] .urlbarView-shortcutContent { color: var(--om-fg-bright) !important; }
.urlbarView-row[selected] .urlbarView-favicon { fill: currentColor !important; stroke: currentColor !important; }
#urlbar-label-box, #urlbar-search-mode-indicator {
  background-color: var(--om-bg-lift) !important;
  color: var(--om-fg-bright) !important;
  border: 1px solid var(--om-line) !important;
  box-shadow: none !important;
}
#urlbar-search-mode-indicator-title { color: var(--om-fg-bright) !important; }
#zen-site-search-hint { color: var(--om-fg-muted) !important; opacity: 1 !important; }
#zen-site-search-hint kbd { background-color: var(--om-fill) !important; color: var(--om-fg) !important; }
.urlbar-input::selection { background-color: var(--om-selection) !important; color: var(--om-selection-fg) !important; }
/* 14. Menus, panels, popups, tooltips */
panel, menupopup, tooltip, #zen-folder-tabs-popup {
  --panel-background: var(--om-menu-bg) !important;
  --panel-background-color: var(--om-menu-bg) !important;
  --panel-color: var(--om-fg) !important;
  --panel-border-color: var(--om-line-strong) !important;
  --panel-separator-color: var(--om-line-soft) !important;
  --arrowpanel-background: var(--om-menu-bg) !important;
  --arrowpanel-color: var(--om-fg) !important;
  --arrowpanel-border-color: var(--om-line-strong) !important;
}
panel::part(content), menupopup::part(content) {
  color: var(--om-fg) !important;
  border: 2px solid transparent !important;
  background:
    linear-gradient(var(--om-menu-bg), var(--om-menu-bg)) padding-box,
    linear-gradient(105deg,
      color-mix(in srgb, var(--om-fg) 78%, transparent),
      color-mix(in srgb, var(--om-accent) 55%, transparent) 38%,
      color-mix(in srgb, var(--om-blue) 65%, transparent) 62%,
      color-mix(in srgb, var(--om-fg) 78%, transparent)) border-box !important;
  box-shadow: none !important;
}
menupopup {
  background-color: var(--om-menu-bg) !important;
  color: var(--om-fg) !important;
  border: 1px solid var(--om-line) !important;
  font-size: 12px !important;
  padding: 4px !important;
}
panel, tooltip { font-size: 12px !important; }
menuitem, menu {
  color: var(--om-fg) !important;
  padding: 4px 10px !important;
  min-height: 28px !important;
  box-shadow: none !important;
  transition: background-color var(--om-ease), color var(--om-ease) !important;
}
menuitem:hover, menu:hover, menuitem[_moz-menuactive="true"], menu[_moz-menuactive="true"] {
  background-color: var(--om-fill-hover) !important;
  color: var(--om-fg-bright) !important;
  box-shadow: inset 2px 0 0 0 var(--om-accent) !important;
}
menuitem[disabled="true"], menu[disabled="true"] { color: var(--om-fg-muted) !important; opacity: 0.55 !important; }
menuitem .menu-accel, menuitem .menu-accel-container, menu .menu-accel {
  font-size: 10px !important;
  letter-spacing: 0.02em !important;
  color: var(--om-fg-muted) !important;
}
menuitem:hover .menu-accel, menuitem[_moz-menuactive="true"] .menu-accel { color: var(--om-fg) !important; }
menuseparator {
  -moz-appearance: none !important;
  appearance: none !important;
  background-color: var(--om-line-soft) !important;
  border: none !important;
  padding: 0 !important;
  min-height: 1px !important;
  max-height: 1px !important;
  height: 1px !important;
  margin: 4px 6px !important;
  opacity: 1 !important;
}
.subviewbutton {
  color: var(--om-fg) !important;
  min-height: 30px !important;
  transition: background-color var(--om-ease), color var(--om-ease), box-shadow var(--om-ease) !important;
}
.subviewbutton:hover:not([disabled]) {
  background-color: var(--om-fill-hover) !important;
  color: var(--om-fg-bright) !important;
  box-shadow: inset 2px 0 0 0 var(--om-accent) !important;
}
.subviewbutton[open], .subviewbutton[checked] {
  background-color: var(--om-selected-bg) !important;
  color: var(--om-fg-bright) !important;
  box-shadow: inset 2px 0 0 0 var(--om-accent) !important;
}
.subviewbutton[disabled] { color: var(--om-fg-muted) !important; opacity: 0.55 !important; }
.subviewbutton .toolbarbutton-icon, .subviewbutton-iconic .toolbarbutton-icon {
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
  -moz-context-properties: fill, fill-opacity !important;
}
.subviewbutton:hover .toolbarbutton-icon, .subviewbutton[open] .toolbarbutton-icon { color: var(--om-accent) !important; }
.subviewbutton-nav::after { color: var(--om-fg-muted) !important; }
.subviewbutton:hover::after { color: var(--om-accent) !important; }
.subviewbutton-shortcut, .subviewbutton .shortcut-label, .subviewbutton .subviewbutton-shortcut, .subviewbutton[shortcut]::after {
  font-size: 9.5px !important;
  font-weight: 600 !important;
  letter-spacing: 0.02em !important;
  color: var(--om-fg-muted) !important;
}
tooltip {
  background-color: var(--om-bg-lift) !important;
  color: var(--om-fg) !important;
  border: 1px solid var(--om-line) !important;
  font-size: 11px !important;
  padding: 4px 8px !important;
}
tooltip::part(content) { background-color: var(--om-bg-lift) !important; color: var(--om-fg) !important; border: 1px solid var(--om-line) !important; }
/* App-menu sync promo & update banners — flat accent-railed cards */
#appMenu-fxa-sign-in-promo, #PanelUI-fxa-menu-sign-in-promo {
  background-color: var(--om-bg-lift) !important;
  color: var(--om-fg) !important;
  border: 1px solid var(--om-line) !important;
  border-left: 2px solid var(--om-accent) !important;
}
#appMenu-fxa-sign-in-promo .fxa-menu-sign-in-promo-heading, #PanelUI-fxa-menu-sign-in-promo .fxa-menu-sign-in-promo-heading {
  color: var(--om-fg-bright) !important;
  font-weight: 600 !important;
}
#appMenu-fxa-sign-in-promo .fxa-menu-sign-in-promo-link, #PanelUI-fxa-menu-sign-in-promo .fxa-menu-sign-in-promo-link {
  color: var(--om-accent) !important;
  text-decoration: underline !important;
  text-underline-offset: 2px !important;
}
#appMenu-fxa-sign-in-promo .fxa-menu-sign-in-promo-link:hover, #PanelUI-fxa-menu-sign-in-promo .fxa-menu-sign-in-promo-link:hover {
  color: var(--om-fg-bright) !important;
}
.panel-banner-item {
  background-color: var(--om-bg-lift) !important;
  color: var(--om-fg) !important;
  border: 1px solid var(--om-line) !important;
  border-left: 2px solid var(--om-accent) !important;
}
.panel-banner-item:hover { background-color: var(--om-surface-2) !important; color: var(--om-fg-bright) !important; }
#appMenu-update-banner-title, .appMenu-update-banner-title { color: var(--om-fg-bright) !important; font-weight: 600 !important; }
#appMenu-update-banner-description, .appMenu-update-banner-description { color: var(--om-fg-muted) !important; }
/* Library panel — a proper Omarchy rail + empty-state canvas */
#zen-library-panel { background-color: var(--om-bg) !important; color: var(--om-fg) !important; border-right: 1px solid var(--om-edge) !important; }
#zen-library-side {
  background-color: var(--om-surface) !important;
  border-right: 1px solid var(--om-line-soft) !important;
  justify-content: flex-start !important;
}
#zen-library-header {
  display: flex !important;
  align-items: center !important;
  height: 44px !important;
  min-height: 44px !important;
  padding: 0 12px !important;
  box-sizing: border-box !important;
  border-bottom: 1px solid var(--om-line-soft) !important;
  &::before {
    content: "LIBRARY" !important;
    font-size: 9px !important;
    font-weight: 700 !important;
    letter-spacing: 0.16em !important;
    color: var(--om-accent) !important;
  }
}
#zen-library-sidebar-tabs {
  height: auto !important;
  min-height: 0 !important;
  margin: 0 !important;
  padding: 8px !important;
  gap: 2px !important;
  justify-content: flex-start !important;
  overflow-y: auto !important;
}
.zen-library-tab {
  --zen-library-sprite-size: 17px !important;
  margin: 0 !important;
  height: 32px !important;
  min-height: 32px !important;
  padding: 0 6px !important;
  flex-direction: row !important;
  justify-content: flex-start !important;
  align-items: center !important;
  gap: 6px !important;
  box-sizing: border-box !important;
  color: var(--om-fg-muted) !important;
  transition: background-color var(--om-ease), color var(--om-ease) !important;
  &::before { border-radius: 0 !important; background: transparent !important; transition: none !important; }
  &:hover { color: var(--om-fg-bright) !important; }
  &:hover::before { background: var(--om-fill-hover) !important; }
  &[active] { color: var(--om-accent) !important; }
  &[active]::before { background: var(--om-selected-bg) !important; box-shadow: inset 2px 0 0 0 var(--om-accent) !important; }
  & label {
    text-align: left !important;
    font-size: 9.5px !important;
    font-weight: 600 !important;
    letter-spacing: 0.04em !important;
    text-transform: uppercase !important;
    line-height: 1 !important;
    white-space: nowrap !important;
    overflow: hidden !important;
    text-overflow: ellipsis !important;
    color: inherit !important;
  }
  .zen-library-tab-icon {
    width: var(--zen-library-sprite-size) !important;
    height: var(--zen-library-sprite-size) !important;
    flex: 0 0 var(--zen-library-sprite-size) !important;
    overflow: clip !important;
  }
  .zen-library-tab-icon-image {
    --zen-library-tab-icon-stroke: currentColor !important;
    --zen-library-tab-icon-fill: color-mix(in srgb, currentColor 35%, transparent) !important;
  }
}
#zen-library-footer {
  margin-top: auto !important;
  height: 42px !important;
  min-height: 42px !important;
  padding: 0 8px !important;
  align-items: center !important;
  box-sizing: border-box !important;
  border-top: 1px solid var(--om-line-soft) !important;
  .toolbarbutton-1 {
    width: 26px !important;
    height: 26px !important;
    min-width: 26px !important;
    min-height: 26px !important;
    padding: 0 !important;
    border: 1px solid transparent !important;
    border-radius: 0 !important;
    color: var(--om-fg-muted) !important;
    fill: currentColor !important;
    transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
    &:hover { background-color: var(--om-fill-hover) !important; border-color: var(--om-line) !important; color: var(--om-fg-bright) !important; }
    .toolbarbutton-icon {
      width: 16px !important;
      height: 16px !important;
      fill: currentColor !important;
      color: inherit !important;
    }
  }
}
#zen-library-content { background-color: var(--om-bg) !important; }
.zen-library-search-top { padding: 10px 12px 8px !important; border-bottom: 1px solid var(--om-line-soft) !important; }
.zen-library-search-header, .zen-library-filter-header { gap: 6px !important; }
.zen-library-search-box, .zen-library-filter-button {
  height: 30px !important;
  padding: 0 8px !important;
  gap: 6px !important;
  box-sizing: border-box !important;
  border: 1px solid var(--om-line) !important;
  border-radius: 0 !important;
  background: var(--om-fill) !important;
  color: var(--om-fg) !important;
  font-size: 11px !important;
  transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
}
.zen-library-search-box { flex: 1 !important; min-width: 0 !important; }
.zen-library-search-box:focus-within { background: var(--om-fill-hover) !important; border-color: var(--om-accent) !important; }
.zen-library-search-box img, .zen-library-filter-button img {
  width: 13px !important;
  height: 13px !important;
  opacity: 0.75 !important;
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
}
.zen-library-search-box input {
  flex: 1 !important;
  font-size: 11px !important;
  letter-spacing: 0 !important;
  color: var(--om-fg) !important;
  &::placeholder { color: var(--om-fg-muted) !important; opacity: 1 !important; }
}
.zen-library-filter-button {
  flex: 0 0 auto !important;
  font-size: 9px !important;
  font-weight: 700 !important;
  letter-spacing: 0.08em !important;
  text-transform: uppercase !important;
  color: var(--om-fg) !important;
  &:hover { background: var(--om-fill-hover) !important; border-color: var(--om-line-strong) !important; color: var(--om-fg-bright) !important; }
}
.zen-library-filter-header h2 {
  margin: 0 !important;
  font-size: 10px !important;
  font-weight: 700 !important;
  letter-spacing: 0.12em !important;
  text-transform: uppercase !important;
  color: var(--om-accent) !important;
}
.zen-library-filter-done {
  height: 30px !important;
  padding: 0 10px !important;
  border: 1px solid var(--om-accent) !important;
  border-radius: 0 !important;
  background: var(--om-selected-bg) !important;
  color: var(--om-fg-bright) !important;
  font-size: 9px !important;
  font-weight: 700 !important;
  letter-spacing: 0.08em !important;
  text-transform: uppercase !important;
}
.zen-library-search-results { padding: 0 10px 10px !important; }
.zen-library-empty {
  padding: 56px 0 !important;
  opacity: 1 !important;
  color: var(--om-fg-muted) !important;
  font-size: 10px !important;
  font-weight: 600 !important;
  letter-spacing: 0.12em !important;
  text-transform: uppercase !important;
  text-align: center !important;
  &::before {
    content: "" !important;
    display: block !important;
    width: 1px !important;
    height: 28px !important;
    margin: 0 auto 16px !important;
    background: var(--om-line-strong) !important;
  }
  &::after {
    content: "" !important;
    display: block !important;
    width: 64px !important;
    height: 1px !important;
    margin: 16px auto 0 !important;
    background: var(--om-line) !important;
  }
}
.zen-library-group h3 {
  margin: 14px 8px 6px !important;
  font-size: 9px !important;
  font-weight: 700 !important;
  letter-spacing: 0.14em !important;
  text-transform: uppercase !important;
  color: var(--om-fg-muted) !important;
  opacity: 1 !important;
}
.zen-library-row {
  padding: 8px 10px !important;
  gap: 10px !important;
  border-radius: 0 !important;
  border-bottom: 1px solid var(--om-line-soft) !important;
  &:hover { background: var(--om-fill-hover) !important; }
}
.zen-library-row-icon { border-radius: 0 !important; }
.zen-library-row-title { font-size: 11px !important; font-weight: 500 !important; color: var(--om-fg) !important; }
.zen-library-row-subtitle { font-size: 9.5px !important; color: var(--om-fg-muted) !important; opacity: 1 !important; }
.zen-library-visit-url { font-size: 9.5px !important; color: var(--om-fg-muted) !important; }
.zen-library-filter-chip {
  height: 26px !important;
  padding: 0 8px !important;
  gap: 5px !important;
  border: 1px solid var(--om-line) !important;
  border-radius: 0 !important;
  background: var(--om-fill) !important;
  color: var(--om-fg) !important;
  font-size: 10px !important;
  &:hover { background: var(--om-fill-hover) !important; border-color: var(--om-line-strong) !important; color: var(--om-fg-bright) !important; }
  &[active] { background: var(--om-selected-bg) !important; border-color: var(--om-accent) !important; color: var(--om-fg-bright) !important; }
  img { width: 12px !important; height: 12px !important; }
}
/* Find bar — compact, square, mono input matching the omnibox */
findbar { background-color: var(--om-bg-lift) !important; color: var(--om-fg) !important; border-top: 1px solid var(--om-line) !important; }
.findbar-textbox {
  background-color: var(--om-field-bg) !important;
  color: var(--om-fg) !important;
  border: 1px solid var(--om-line) !important;
  font-size: 12px !important;
  min-height: 26px !important;
  padding-inline: 8px !important;
  outline: none !important;
}
.findbar-textbox:focus { background-color: var(--om-menu-bg) !important; border-color: var(--om-accent) !important; }
.findbar-textbox::placeholder { color: var(--om-fg-muted) !important; opacity: 1 !important; }
findbar checkbox, findbar label { color: var(--om-fg) !important; font-size: 12px !important; }
/* Hovered-link status chip — mono, quiet, bottom-left of the page */
#statuspanel {
  padding: 0 !important;
  margin: 0 !important;
  max-width: 64vw !important;
  pointer-events: none !important;
  z-index: 10000 !important;
}
#statuspanel-label {
  margin: 0 !important;
  padding: 5px 10px !important;
  background-color: var(--om-bg-lift) !important;
  color: var(--om-fg-bright) !important;
  border: 1px solid var(--om-line) !important;
  border-left: 2px solid var(--om-accent) !important;
  box-shadow: none !important;
  font-size: 10px !important;
  letter-spacing: 0.01em !important;
  text-shadow: none !important;
  opacity: 1 !important;
  backdrop-filter: none !important;
}
/* 15. Selection, scrollbars, focus */
::selection { background-color: var(--om-selection) !important; color: var(--om-selection-fg) !important; }
:root { scrollbar-color: color-mix(in srgb, var(--om-accent) 38%, transparent) transparent !important; scrollbar-width: thin !important; }
#nav-bar toolbarbutton:focus-visible, #zen-sidebar-foot-buttons toolbarbutton:focus-visible, #zen-sidebar-top-buttons toolbarbutton:focus-visible, .zen-current-workspace-indicator:focus-visible, .zen-workspaces-actions:focus-visible, .tabbrowser-tab:focus-visible .tab-background, .zen-workspace-pinned-tabs-section > .tabbrowser-tab:focus-visible, .subviewbutton:focus-visible, menuitem:focus-visible, menu:focus-visible, button:focus-visible {
  outline: 2px solid var(--om-accent) !important;
  outline-offset: -2px !important;
}
/* 16. Collapsed rail — keep Zen's 48px icon mode intact */
:root:not([zen-sidebar-expanded="true"]) {
  #zen-sidebar-top-buttons {
    height: auto !important;
    min-height: 0 !important;
    max-height: none !important;
    flex: 0 0 auto !important;
    padding: 0 !important;
  }
  #zen-sidebar-top-buttons-customization-target { flex-direction: column !important; align-items: center !important; }
  #nav-bar {
    height: auto !important;
    min-height: 0 !important;
    max-height: none !important;
    flex: 0 0 auto !important;
    padding: 0 !important;
  }
  #nav-bar::after { display: none !important; }
  #nav-bar #urlbar-container:has(#urlbar:not([breakout-extend])) { height: auto !important; min-height: 0 !important; max-height: none !important; }
  .zen-current-workspace-indicator { padding: 0 !important; justify-content: center !important; border-bottom: none !important; }
  .zen-workspaces-actions {
    width: 100% !important;
    height: 100% !important;
    min-width: 0 !important;
    min-height: 0 !important;
  }
  .zen-current-workspace-indicator-stack { margin: 0 !important; }
  .zen-workspace-pinned-tabs-section > .pinned-tabs-container-separator { display: none !important; }
  .zen-workspace-normal-tabs-section { padding: 4px 6px !important; }
  .tabbrowser-tab .tab-content { padding: 0 !important; justify-content: center !important; }
  .tabbrowser-tab .tab-close-button { display: none !important; }
  #zen-sidebar-foot-buttons {
    height: auto !important;
    min-height: 0 !important;
    max-height: none !important;
    flex-direction: column !important;
    align-items: center !important;
    justify-content: flex-start !important;
    padding: 5px 0 0 !important;
    border-top: none !important;
  }
}

/* 17. Taskbar Tab web apps — pure page canvas, no sidebar, toolbar or frame */
:root[taskbartab] #navigator-toolbox,
:root[taskbartab] #zen-sidebar-splitter,
:root[taskbartab] #zen-appcontent-navbar-container,
:root[taskbartab] #nav-bar {
  display: none !important;
}
:root[taskbartab] #main-window,
:root[taskbartab] #browser,
:root[taskbartab] #zen-main-app-wrapper,
:root[taskbartab] #zen-appcontent-wrapper {
  background-color: var(--om-bg) !important;
}
:root[taskbartab] #zen-tabbox-wrapper {
  margin: 0 !important;
}
:root[taskbartab] #zen-tabbox-wrapper::after {
  display: none !important;
}
:root[taskbartab] .browserSidebarContainer:not(.zen-glance-overlay) {
  outline: none !important;
}
