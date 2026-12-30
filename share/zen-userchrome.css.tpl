/* ==========================================================================
   Omarchy · Zen Browser chrome — "Rail"
   Rendered from zen-userchrome.css.tpl by zen-omarchy-theme.
   The in-browser watcher loads the rendered CSS as an agent stylesheet.
   Older installs may also symlink it into a profile as chrome/userChrome.css.
   ========================================================================== */
/* 1. Omarchy palette and live shell tokens — monospace UI, controls, spacing */
:root {
  --om-bg:           {{ background }} !important;
  --om-bg-deep:      {{ darker_background }} !important;
  --om-bg-lift:      {{ lighter_background }} !important;
  --om-fg:           {{ foreground }} !important;
  --om-fg-bright:    {{ bright_foreground }} !important;
  --om-fg-muted:     {{ muted }} !important;
  --om-accent:       {{ accent }} !important;
  --om-blue:         {{ blue }} !important;
  --om-selection:    {{ om_selection_bg }} !important;
  --om-selection-fg: {{ om_control_selected_color }} !important;
  /* Omarchy UI is monospace: bar, launcher, menus, controls. */
  --om-font-ui:   {{ om_font_family }} !important;
  /* Corner radius and gaps follow Hyprland decoration:rounding and
     general:gaps_out live, the same values the Omarchy shell reads. */
  --om-radius:       {{ om_radius }} !important;
  --om-radius-small: {{ om_radius_small }} !important;
  --om-gaps-out:     {{ om_gaps_out }} !important;
  /* Type scale from [font] base-size and overrides in shell.toml. */
  --om-font-caption:      {{ om_font_caption }} !important;
  --om-font-body-small:   {{ om_font_body_small }} !important;
  --om-font-body:         {{ om_font_body }} !important;
  --om-font-subtitle:     {{ om_font_subtitle }} !important;
  --om-font-title:        {{ om_font_title }} !important;
  --om-font-heading:      {{ om_font_heading }} !important;
  --om-font-display:      {{ om_font_display }} !important;
  --om-font-display-large: {{ om_font_display_large }} !important;
  --om-font-icon-small:   {{ om_font_icon_small }} !important;
  --om-font-icon:         {{ om_font_icon }} !important;
  --om-font-icon-large:   {{ om_font_icon_large }} !important;
  /* Spacing scale from [spacing] and [font] base-size in shell.toml. */
  --om-space-hairline: {{ om_space_hairline }} !important;
  --om-space-xxs:  {{ om_space_xxs }} !important;
  --om-space-xs:   {{ om_space_xs }} !important;
  --om-space-sm:   {{ om_space_sm }} !important;
  --om-space-md:   {{ om_space_md }} !important;
  --om-space-lg:   {{ om_space_lg }} !important;
  --om-space-xl:   {{ om_space_xl }} !important;
  --om-space-xxl:  {{ om_space_xxl }} !important;
  --om-space-xxxl: {{ om_space_xxxl }} !important;
  --om-space-huge: {{ om_space_huge }} !important;
  --om-control-gap:       {{ om_control_gap }} !important;
  --om-control-padding-x: {{ om_control_padding_x }} !important;
  --om-control-padding-y: {{ om_control_padding_y }} !important;
  --om-input-padding-y:   {{ om_input_padding_y }} !important;
  --om-control-height:    {{ om_control_height }} !important;
  --om-popup-row-height:  {{ om_popup_row_height }} !important;
  --om-row-gap:           {{ om_row_gap }} !important;
  --om-row-padding-x:     {{ om_row_padding_x }} !important;
  --om-label-gap:         {{ om_label_gap }} !important;
  --om-panel-gap:         {{ om_panel_gap }} !important;
  --om-panel-padding:     {{ om_panel_padding }} !important;
  --om-popup-padding:     {{ om_popup_padding }} !important;
  --om-bar-height:        {{ om_bar_height }} !important;
  --om-bar-vertical:      {{ om_bar_vertical }} !important;
  /* Omarchy [controls] state tokens: color, fill, border color and width. */
  --om-control-normal-color:   {{ om_control_normal_color }} !important;
  --om-control-normal-bg:      {{ om_control_normal_bg }} !important;
  --om-control-normal-border:  {{ om_control_normal_border }} !important;
  --om-control-normal-border-paint: {{ om_control_normal_border_paint }} !important;
  --om-control-normal-border-width: {{ om_control_normal_border_width }} !important;
  --om-control-hover-color:    {{ om_control_hover_color }} !important;
  --om-control-hover-bg:       {{ om_control_hover_bg }} !important;
  --om-control-hover-border:   {{ om_control_hover_border }} !important;
  --om-control-hover-border-paint: {{ om_control_hover_border_paint }} !important;
  --om-control-hover-border-width: {{ om_control_hover_border_width }} !important;
  --om-control-focus-color:    {{ om_control_focus_color }} !important;
  --om-control-focus-bg:       {{ om_control_focus_bg }} !important;
  --om-control-focus-border:   {{ om_control_focus_border }} !important;
  --om-control-focus-border-paint: {{ om_control_focus_border_paint }} !important;
  --om-control-focus-border-width: {{ om_control_focus_border_width }} !important;
  --om-control-selected-color:  {{ om_control_selected_color }} !important;
  --om-control-selected-bg:     {{ om_control_selected_bg }} !important;
  --om-control-selected-border: {{ om_control_selected_border }} !important;
  --om-control-selected-border-paint: {{ om_control_selected_border_paint }} !important;
  --om-control-selected-border-width: {{ om_control_selected_border_width }} !important;
  --om-control-pressed-color:   {{ om_control_pressed_color }} !important;
  --om-control-pressed-bg:      {{ om_control_pressed_bg }} !important;
  /* Omarchy surfaces: [bar], [popups], [menu], [launcher], [tooltip]. */
  --om-bar-bg:       {{ om_bar_bg }} !important;
  --om-bar-text:     {{ om_bar_text }} !important;
  --om-bar-active:   {{ om_bar_active }} !important;
  --om-popups-bg:    {{ om_popups_bg }} !important;
  --om-popups-text:  {{ om_popups_text }} !important;
  --om-popups-border: {{ om_popups_border }} !important;
  --om-popups-border-paint: {{ om_popups_border_paint }} !important;
  --om-popups-border-width: {{ om_popups_border_width }} !important;
  --om-tooltip-bg:     {{ om_tooltip_bg }} !important;
  --om-tooltip-text:   {{ om_tooltip_text }} !important;
  --om-tooltip-border: {{ om_tooltip_border }} !important;
  --om-tooltip-border-paint: {{ om_tooltip_border_paint }} !important;
  --om-tooltip-border-width: {{ om_tooltip_border_width }} !important;
  --om-menu-bg:              {{ om_menu_bg }} !important;
  --om-menu-text:            {{ om_menu_text }} !important;
  --om-menu-border:          {{ om_menu_border }} !important;
  --om-menu-border-paint:    {{ om_menu_border_paint }} !important;
  --om-menu-border-width:    {{ om_menu_border_width }} !important;
  --om-menu-selected-bg:     {{ om_menu_selected_bg }} !important;
  --om-menu-selected-bg-flat: {{ om_menu_selected_bg_flat }} !important;
  --om-menu-selected-text:   {{ om_menu_selected_text }} !important;
  --om-menu-selected-border: {{ om_menu_selected_border }} !important;
  --om-menu-selected-border-paint: {{ om_menu_selected_border_paint }} !important;
  --om-menu-selected-border-width: {{ om_menu_selected_border_width }} !important;
  --om-launcher-bg:              {{ om_launcher_bg }} !important;
  --om-launcher-text:            {{ om_launcher_text }} !important;
  --om-launcher-border:          {{ om_launcher_border }} !important;
  --om-launcher-border-paint:    {{ om_launcher_border_paint }} !important;
  --om-launcher-border-width:    {{ om_launcher_border_width }} !important;
  --om-launcher-selected-bg:     {{ om_launcher_selected_bg }} !important;
  --om-launcher-selected-bg-flat: {{ om_launcher_selected_bg_flat }} !important;
  --om-launcher-selected-text:   {{ om_launcher_selected_text }} !important;
  --om-launcher-selected-border: {{ om_launcher_selected_border }} !important;
  --om-launcher-selected-border-paint: {{ om_launcher_selected_border_paint }} !important;
  --om-launcher-selected-border-width: {{ om_launcher_selected_border_width }} !important;
  /* Semantic aliases used by the browser chrome. */
  --om-surface:      var(--om-bar-bg) !important;
  --om-surface-2:    var(--om-control-hover-bg) !important;
  --om-fg-dim:       {{ om_fg_dim }} !important;
  --om-fg-soft:      {{ om_fg_soft }} !important;
  --om-fg-faint:     {{ om_fg_faint }} !important;
  --om-accent-soft:  {{ om_accent_soft }} !important;
  --om-accent-shaded-dark: {{ om_accent_shaded_dark }} !important;
  --om-accent-shaded:      {{ om_accent_shaded }} !important;
  --om-accent-mid-tone:    {{ om_accent_mid_tone }} !important;
  --om-accent-secondary:   {{ om_accent_secondary }} !important;
  --om-field-bg:       var(--om-control-normal-bg) !important;
  --om-field-bg-hover: var(--om-control-hover-bg) !important;
  --om-fill:           var(--om-control-normal-bg) !important;
  --om-fill-hover:     var(--om-control-hover-bg) !important;
  --om-fill-active:    var(--om-control-pressed-bg) !important;
  --om-selected-bg:    var(--om-control-selected-bg) !important;
  /* Hairlines are foreground-alpha like PanelSeparator (0.12). */
  --om-line-soft:   {{ om_line_soft }} !important;
  --om-line:        var(--om-control-normal-border) !important;
  --om-line-strong: var(--om-control-hover-border) !important;
  --om-edge:        var(--om-control-selected-border) !important;
  --om-ease:        140ms cubic-bezier(0.23, 1, 0.32, 1) !important;
}
/* 2. Type — one monospace family for the whole chrome, ligatures off */
:root, :root * { font-family: var(--om-font-ui) !important; font-variant-ligatures: none !important; font-feature-settings: "calt" 0, "liga" 0 !important; }
/* 3. Geometry — corners follow Hyprland rounding, no CSS blur or shadows */
:root {
  --zen-border-radius: var(--om-radius) !important;
  --zen-border-radius-1: var(--om-radius) !important;
  --zen-border-radius-2: var(--om-radius) !important;
  --zen-border-radius-4: var(--om-radius) !important;
  --zen-border-radius-5: var(--om-radius) !important;
  --zen-border-radius-6: var(--om-radius) !important;
  --zen-border-radius-8: var(--om-radius) !important;
  --zen-border-radius-10: var(--om-radius) !important;
  --zen-border-radius-12: var(--om-radius) !important;
  --zen-border-radius-14: var(--om-radius) !important;
  --zen-border-radius-15: var(--om-radius) !important;
  --zen-border-radius-16: var(--om-radius) !important;
  --zen-border-radius-18: var(--om-radius) !important;
  --zen-border-radius-20: var(--om-radius) !important;
  --zen-border-radius-22: var(--om-radius) !important;
  --zen-border-radius-24: var(--om-radius) !important;
  --zen-border-radius-30: var(--om-radius) !important;
  --zen-border-radius-pill: var(--om-radius) !important;
  --zen-border-radius-round: 50% !important;
  --zen-squircle-value: 1 !important;
  --border-radius-small: var(--om-radius-small) !important;
  --border-radius-medium: var(--om-radius) !important;
  --border-radius-large: var(--om-radius) !important;
  --tab-border-radius: var(--om-radius) !important;
  --toolbarbutton-border-radius: var(--om-radius) !important;
  --panel-border-radius: var(--om-radius) !important;
  --popup-border-radius: var(--om-radius) !important;
  --arrowpanel-menuitem-border-radius: var(--om-radius) !important;
  --zen-native-inner-radius: var(--om-radius) !important;
  --zen-big-shadow: none !important;
  --zen-box-shadow-glow: none !important;
  --zen-box-shadow-glow-small: none !important;
  --zen-box-shadow-hairline: none !important;
  --zen-box-shadow-ring: none !important;
}
/* Zen re-declares radii on the toolbox and tab strip. A declaration on the
   element itself beats an inherited !important from :root, so pin these on
   the containers too. */
#navigator-toolbox, #navigator-toolbox *, .zen-library-space-body, .zen-library-space-body *, panel, menupopup, tooltip {
  --border-radius-small: var(--om-radius-small) !important;
  --border-radius-medium: var(--om-radius) !important;
  --tab-border-radius: var(--om-radius) !important;
  --toolbarbutton-border-radius: var(--om-radius) !important;
  --panel-border-radius: var(--om-radius) !important;
  --popup-border-radius: var(--om-radius) !important;
  --arrowpanel-menuitem-border-radius: var(--om-radius) !important;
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
  --zen-toolbar-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  --zen-workspace-indicator-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  --toolbox-textcolor: var(--om-fg) !important;
  --toolbox-textcolor-inactive: var(--om-fg) !important;
  --toolbar-color: var(--om-fg) !important;
  --toolbar-text-color: var(--om-fg) !important;
  --toolbar-field-color: var(--om-fg) !important;
  --toolbar-color-scheme: dark !important;
  --tab-selected-color-scheme: dark !important;
  /* Derived accent ramps Zen writes inline from the system accent colour */
  --zen-theme-shaded-dark: var(--om-accent-shaded-dark) !important;
  --zen-theme-shaded: var(--om-accent-shaded) !important;
  --zen-theme-mid-tone: var(--om-accent-mid-tone) !important;
  --zen-theme-tinted-light: var(--om-fg-bright) !important;
  --zen-colors-primary: var(--om-accent) !important;
  --zen-colors-secondary: var(--om-accent-secondary) !important;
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
  --zen-appcontent-border: var(--om-space-hairline) solid var(--om-line-soft) !important;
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
  --promo-border-radius: var(--om-radius) !important;
  --promo-light-background: var(--om-bg-lift) !important;
  --promo-dark-background: var(--om-bg-lift) !important;
  --promo-light-text: var(--om-fg) !important;
  --promo-dark-text: var(--om-fg) !important;
  --promo-light-icon-border: var(--om-line) !important;
  --promo-dark-icon-border: var(--om-line) !important;
}
/* Denser omnibox rows, square inner chrome */
.urlbar, #urlbar { --urlbarview-row-min-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important; --urlbar-inner-border-radius: var(--om-radius-small) !important; --urlbar-icon-border-radius: var(--om-radius-small) !important; }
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
  --zen-theme-shaded-dark: var(--om-accent-shaded-dark) !important;
  --zen-theme-shaded: var(--om-accent-shaded) !important;
  --zen-theme-mid-tone: var(--om-accent-mid-tone) !important;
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
  border-inline-end: var(--om-space-hairline) solid var(--om-edge) !important;
  box-shadow: none !important;
  counter-reset: om-tabs !important;
}
:root[zen-right-side="true"] #navigator-toolbox { border-inline-end: 0 !important; border-inline-start: var(--om-space-hairline) solid var(--om-edge) !important; }
#nav-bar { background-color: transparent !important; }
/* Let the toolbox border be the only visible seam; the splitter stays a
   wide invisible grab target with a quiet accent flash on hover. */
#zen-sidebar-splitter { background-color: transparent !important; transition: background-color var(--om-ease) !important; }
#zen-sidebar-splitter:hover { background-color: var(--om-edge) !important; }
#zen-appcontent-navbar-container { background-color: var(--om-surface) !important; border-bottom: var(--om-space-hairline) solid var(--om-line-soft) !important; }
/* Content — the page sits in a square frame on a deep ink gutter */
#zen-appcontent-wrapper { background-color: var(--om-bg-deep) !important; }
#zen-tabbox-wrapper { position: relative !important; margin: calc(var(--om-gaps-out) * 2) !important; }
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
  outline: var(--om-space-hairline) solid var(--om-edge) !important;
  outline-offset: calc(0px - var(--om-space-hairline)) !important;
  border-radius: var(--om-radius) !important;
  overflow: clip !important;
}
:root[inDOMFullscreen] .browserSidebarContainer, :root[sizemode="fullscreen"] .browserSidebarContainer { outline: none !important; border-radius: 0 !important; overflow: visible !important; }
.browserSidebarContainer:not(.zen-glance-overlay) > .browserContainer, .browserSidebarContainer:not(.zen-glance-overlay) > browser {
  box-shadow: none !important;
}
/* 7. Command deck — 28px Omarchy controls on a 4px rhythm */
#zen-sidebar-top-buttons {
  --zen-toolbar-height: calc(var(--om-control-height) + var(--om-space-lg)) !important;
  height: calc(var(--om-control-height) + var(--om-space-lg)) !important;
  min-height: calc(var(--om-control-height) + var(--om-space-lg)) !important;
  max-height: calc(var(--om-control-height) + var(--om-space-lg)) !important;
  flex: 0 0 calc(var(--om-control-height) + var(--om-space-lg)) !important;
  margin: 0 !important;
  padding: 0 var(--om-space-sm) !important;
  align-items: center !important;
  justify-content: flex-start !important;
}
#zen-sidebar-top-buttons-customization-target { gap: var(--om-space-xxs) !important; align-items: center !important; }
#zen-sidebar-top-buttons .toolbarbutton-1, #zen-sidebar-top-buttons-customization-target > .toolbarbutton-1, #nav-bar .toolbarbutton-1 {
  width: var(--om-control-height) !important;
  height: var(--om-control-height) !important;
  min-width: var(--om-control-height) !important;
  min-height: var(--om-control-height) !important;
  margin: 0 !important;
  padding: 0 !important;
  box-sizing: border-box !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
  transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
}
#zen-sidebar-top-buttons .toolbarbutton-1:hover, #zen-sidebar-top-buttons-customization-target > .toolbarbutton-1:hover, #nav-bar .toolbarbutton-1:hover {
  background-color: var(--om-control-hover-bg) !important;
  border-width: var(--om-control-hover-border-width) !important;
  border-color: var(--om-control-hover-border) !important;
  color: var(--om-fg-bright) !important;
}
#zen-sidebar-top-buttons .toolbarbutton-1:active, #zen-sidebar-top-buttons-customization-target > .toolbarbutton-1:active, #nav-bar .toolbarbutton-1:active {
  background-color: var(--om-control-pressed-bg) !important;
  border-width: var(--om-control-hover-border-width) !important;
  border-color: var(--om-control-hover-border) !important;
  color: var(--om-fg-bright) !important;
}
#zen-sidebar-top-buttons .toolbarbutton-1:is([open], [checked], [panelopen]), #zen-sidebar-top-buttons-customization-target > .toolbarbutton-1:is([open], [checked], [panelopen]) {
  background-color: var(--om-control-selected-bg) !important;
  border-width: var(--om-control-selected-border-width) !important;
  border-color: var(--om-control-selected-border) !important;
  color: var(--om-fg-bright) !important;
}
#zen-sidebar-top-buttons toolbarbutton .toolbarbutton-icon, #zen-sidebar-top-buttons .toolbarbutton-badge-stack, #nav-bar toolbarbutton .toolbarbutton-icon {
  color: inherit !important;
  fill: currentColor !important;
}
#zen-sidebar-top-buttons-customization-target > toolbarbutton:not([disabled="true"]):not(#stop-reload-button) { color: var(--om-fg) !important; }
#zen-sidebar-top-buttons-customization-target > toolbarbutton[disabled="true"] { color: var(--om-fg-muted) !important; opacity: 0.45 !important; }
#zen-sidebar-top-buttons-customization-target > #stop-reload-button > toolbarbutton:not([disabled="true"]) { color: var(--om-fg) !important; }
#zen-sidebar-top-buttons-separator {
  height: var(--om-space-hairline) !important;
  min-height: var(--om-space-hairline) !important;
  margin: 0 var(--om-space-lg) !important;
  align-self: center !important;
  background-color: var(--om-line-soft) !important;
  pointer-events: none !important;
}
#nav-bar {
  --zen-toolbar-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  position: relative !important;
  height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  min-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  max-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  flex: 0 0 calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  padding: 0 var(--om-space-sm) var(--om-space-md) !important;
}
#nav-bar::after {
  content: "" !important;
  position: absolute !important;
  left: calc(0px - var(--om-space-sm) - var(--om-space-hairline)) !important;
  right: calc(0px - var(--om-space-sm) - var(--om-space-hairline)) !important;
  bottom: 0 !important;
  height: var(--om-space-hairline) !important;
  background-color: var(--om-line-soft) !important;
  pointer-events: none !important;
}
#nav-bar #urlbar-container:has(#urlbar:not([breakout-extend])) { height: calc(var(--om-control-height) + var(--om-space-md)) !important; min-height: calc(var(--om-control-height) + var(--om-space-md)) !important; max-height: calc(var(--om-control-height) + var(--om-space-md)) !important; }
#urlbar:not([breakout-extend]) { height: calc(var(--om-control-height) + var(--om-space-md)) !important; --urlbar-height: calc(var(--om-control-height) + var(--om-space-sm)) !important; --urlbar-container-height: calc(var(--om-control-height) + var(--om-space-md)) !important; }
/* 8. Workspace bar — a real space switcher, not a floating word */
.zen-current-workspace-indicator {
  --zen-workspace-indicator-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  min-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  max-height: calc(var(--om-control-height) + var(--om-space-xxxl)) !important;
  padding: 0 var(--om-space-lg) 0 var(--om-space-xxl) !important;
  gap: var(--om-space-xl) !important;
  color: var(--om-accent) !important;
  border-bottom: var(--om-space-hairline) solid var(--om-line-soft) !important;
  transition: background-color var(--om-ease) !important;
}
.zen-current-workspace-indicator::before {
  background: transparent !important;
  top: var(--om-space-sm) !important;
  left: var(--om-space-sm) !important;
  width: calc(100% - var(--om-space-lg)) !important;
  height: calc(100% - var(--om-space-lg)) !important;
  border-radius: var(--om-radius) !important;
}
.zen-current-workspace-indicator:hover::before, .zen-current-workspace-indicator[open="true"]::before { background: var(--om-control-hover-bg) !important; }
.zen-current-workspace-indicator-stack {
  display: flex !important;
  align-items: center !important;
  justify-content: center !important;
  width: calc(var(--om-font-icon) + var(--om-space-md)) !important;
  height: calc(var(--om-font-icon) + var(--om-space-md)) !important;
  min-width: calc(var(--om-font-icon) + var(--om-space-md)) !important;
  margin: 0 !important;
  box-sizing: border-box !important;
  background-color: var(--om-control-normal-bg) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius) !important;
  color: var(--om-accent) !important;
  -moz-context-properties: fill, fill-opacity !important;
  transition: background-color var(--om-ease), border-color var(--om-ease) !important;
}
.zen-current-workspace-indicator:hover .zen-current-workspace-indicator-stack {
  background-color: var(--om-control-hover-bg) !important;
  border-width: var(--om-control-hover-border-width) !important;
  border-color: var(--om-control-hover-border) !important;
}
.zen-current-workspace-indicator-chevron {
  display: flex !important;
  opacity: 1 !important;
  width: var(--om-font-icon-small) !important;
  height: var(--om-font-icon-small) !important;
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
  font-size: var(--om-font-caption) !important;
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
  width: calc(var(--om-control-height) - var(--om-space-sm)) !important;
  height: calc(var(--om-control-height) - var(--om-space-sm)) !important;
  min-width: calc(var(--om-control-height) - var(--om-space-sm)) !important;
  min-height: calc(var(--om-control-height) - var(--om-space-sm)) !important;
  padding: 0 !important;
  margin-inline-start: auto !important;
  display: flex !important;
  align-items: center !important;
  justify-content: center !important;
  visibility: visible !important;
  opacity: 1 !important;
  pointer-events: auto !important;
  box-sizing: border-box !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  color: var(--om-fg-muted) !important;
  transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
}
.zen-workspaces-actions:hover, .zen-workspaces-actions[open="true"] {
  background-color: var(--om-control-hover-bg) !important;
  border-width: var(--om-control-hover-border-width) !important;
  border-color: var(--om-control-hover-border) !important;
  color: var(--om-fg-bright) !important;
}
.zen-workspaces-actions .toolbarbutton-icon {
  width: calc(var(--om-font-icon-large) + var(--om-space-md)) !important;
  height: calc(var(--om-font-icon-large) + var(--om-space-md)) !important;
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
  column-gap: var(--om-space-md) !important;
  row-gap: var(--om-space-md) !important;
  align-content: start !important;
  align-items: stretch !important;
  padding: var(--om-control-height) var(--om-space-xl) var(--om-space-xl) !important;
  margin: 0 !important;
  width: 100% !important;
  min-width: 100% !important;
  max-width: 100% !important;
  box-sizing: border-box !important;
  position: relative !important;
  border-bottom: var(--om-space-hairline) solid var(--om-line-soft) !important;
  counter-reset: om-pinned !important;
  &::before {
    content: "PINNED" !important;
    position: absolute !important;
    top: var(--om-space-lg) !important;
    left: var(--om-space-xxl) !important;
    font-size: var(--om-font-caption) !important;
    font-weight: 700 !important;
    letter-spacing: 0.14em !important;
    color: var(--om-fg-muted) !important;
    pointer-events: none !important;
  }
  &::after {
    content: counter(om-pinned, decimal-leading-zero) !important;
    position: absolute !important;
    top: var(--om-space-lg) !important;
    right: var(--om-space-xxl) !important;
    font-size: var(--om-font-caption) !important;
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
    min-height: calc(var(--om-control-height) + var(--om-space-xxs)) !important;
    height: calc(var(--om-control-height) + var(--om-space-xxs)) !important;
    margin: 0 !important;
    padding: 0 !important;
    overflow: hidden !important;
    box-sizing: border-box !important;
    background-color: var(--om-control-normal-bg) !important;
    border-width: var(--om-control-normal-border-width) !important;
    border-style: solid !important;
    border-color: var(--om-control-normal-border) !important;
    border-radius: var(--om-radius) !important;
    transition: background-color var(--om-ease), border-color var(--om-ease) !important;
    &:hover {
      background-color: var(--om-control-hover-bg) !important;
      border-width: var(--om-control-hover-border-width) !important;
      border-color: var(--om-control-hover-border) !important;
    }
    &:is([selected], [visuallyselected]) {
      background-color: var(--om-control-selected-bg) !important;
      border-width: var(--om-control-selected-border-width) !important;
      border-color: var(--om-control-selected-border) !important;
      box-shadow: none !important;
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
      padding: 0 var(--om-space-md) !important;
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
      width: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
      min-width: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
      height: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
      margin: 0 var(--om-space-md) 0 0 !important;
      &:has(.tab-icon-image:is([src=""], :not([src])))::after {
        content: "" !important;
        position: absolute !important;
        left: 50% !important;
        top: 50% !important;
        width: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
        height: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
        background: var(--om-control-normal-bg) !important;
        border-width: var(--om-control-normal-border-width) !important;
        border-style: solid !important;
        border-color: var(--om-control-normal-border) !important;
        border-radius: var(--om-radius-small) !important;
        box-sizing: border-box !important;
        transform: translate(-50%, -50%) !important;
      }
    }
    .tab-icon-image {
      display: block !important;
      width: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
      height: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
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
      font-size: var(--om-font-body-small) !important;
      font-weight: 500 !important;
      line-height: 1.2 !important;
      letter-spacing: -0.01em !important;
      color: var(--om-fg-dim) !important;
    }
    &:is([selected], [visuallyselected]) .tab-label { color: var(--om-fg-bright) !important; font-weight: 600 !important; }
    &:has(.tab-icon-image:is([src=""], :not([src])))::before {
      content: attr(label) !important;
      position: absolute !important;
      left: calc(var(--om-font-icon) + var(--om-space-xxs) - 0.5ch) !important;
      top: 50% !important;
      transform: translateY(-50%) !important;
      display: block !important;
      width: 1ch !important;
      height: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
      line-height: calc(var(--om-font-icon) + var(--om-space-xxs) - var(--om-space-hairline)) !important;
      overflow: hidden !important;
      white-space: nowrap !important;
      text-transform: uppercase !important;
      font-size: var(--om-font-caption) !important;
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
  padding: var(--om-space-lg) var(--om-space-xl) var(--om-space-xl) !important;
  width: 100% !important;
  box-sizing: border-box !important;
}
.zen-workspace-normal-tabs-section > #tabbrowser-arrowscrollbox-periphery { display: none !important; }
/* 11. Tabs — full-width rows, crisp labels, clear selection and motion */
:root, #tabbrowser-tabs, .zen-workspace-tabs-section, .tabbrowser-tab, #tabbrowser-arrowscrollbox, zen-workspace {
  --tab-min-height: calc(var(--om-control-height) + var(--om-space-sm)) !important;
  --tab-label-line-height: 1.3 !important;
  --tab-margin-block: var(--om-space-xxs) !important;
}
.zen-workspace-normal-tabs-section .tabbrowser-tab { width: 100% !important; min-width: 0 !important; max-width: 100% !important; }
.tabbrowser-tab { min-height: calc(var(--om-control-height) + var(--om-space-lg)) !important; font-size: var(--om-font-body) !important; }
.tabbrowser-tab > .tab-stack { width: 100% !important; }
.tabbrowser-tab .tab-background {
  background-color: transparent !important;
  width: 100% !important;
  margin: var(--om-space-xxs) 0 !important;
  box-sizing: border-box !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  box-shadow: none !important;
  transition: background-color var(--om-ease), border-color var(--om-ease) !important;
}
.zen-workspace-normal-tabs-section .tabbrowser-tab:hover:not([selected], [visuallyselected]) .tab-background {
  background-color: var(--om-control-hover-bg) !important;
  border-width: var(--om-control-hover-border-width) !important;
  border-color: var(--om-control-hover-border) !important;
}
.zen-workspace-normal-tabs-section .tabbrowser-tab:is([selected], [visuallyselected]) .tab-background, .zen-workspace-normal-tabs-section .tabbrowser-tab[multiselected] .tab-background {
  background-color: var(--om-control-selected-bg) !important;
  border-width: var(--om-control-selected-border-width) !important;
  border-color: var(--om-control-selected-border) !important;
  box-shadow: none !important;
}
.zen-workspace-normal-tabs-section .tabbrowser-tab:is([selected], [visuallyselected]):hover .tab-background {
  background-color: var(--om-control-selected-bg) !important;
}
.tabbrowser-tab .tab-content { padding: 0 var(--om-space-xxs) 0 var(--om-space-sm) !important; align-items: center !important; }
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
  left: 50% !important;
  top: 50% !important;
  width: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
  height: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
  background: var(--om-control-normal-bg) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius-small) !important;
  box-sizing: border-box !important;
  transform: translate(-50%, -50%) !important;
  transition: border-color var(--om-ease), background-color var(--om-ease) !important;
}
.tabbrowser-tab:has(.tab-icon-image:is([src=""], :not([src])))::before {
  content: attr(label) !important;
  position: absolute !important;
  left: calc(var(--om-space-sm) + (var(--om-font-icon) + var(--om-space-xxs)) * 0.706 - 0.5ch) !important;
  top: 50% !important;
  transform: translateY(-50%) !important;
  display: block !important;
  width: 1ch !important;
  height: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
  line-height: calc(var(--om-font-icon) + var(--om-space-xxs) - var(--om-space-hairline)) !important;
  overflow: hidden !important;
  white-space: nowrap !important;
  text-transform: uppercase !important;
  font-size: var(--om-font-caption) !important;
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
  border-color: var(--om-control-hover-border) !important;
  background-color: var(--om-control-hover-bg) !important;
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
  font-size: var(--om-font-body) !important;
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
.zen-tab-sublabel { font-size: var(--om-font-caption) !important; letter-spacing: 0.03em !important; color: var(--om-fg-muted) !important; }
/* Close affordance: roomy 24px hit area, shown on hover / selection only */
.tabbrowser-tab .tab-close-button {
  display: block !important;
  width: calc(var(--om-control-height) - var(--om-space-md)) !important;
  height: calc(var(--om-control-height) - var(--om-space-md)) !important;
  min-width: calc(var(--om-control-height) - var(--om-space-md)) !important;
  padding: 0 !important;
  margin: 0 var(--om-space-xxs) 0 0 !important;
  border-radius: var(--om-radius) !important;
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
  opacity: 0 !important;
  visibility: visible !important;
  --zen-tab-button-line-length: var(--om-space-lg) !important;
  transition: background-color var(--om-ease), color var(--om-ease), opacity var(--om-ease) !important;
}
.tabbrowser-tab:hover .tab-close-button, .tabbrowser-tab:is([selected], [visuallyselected]) .tab-close-button {
  opacity: 1 !important;
  color: var(--om-fg) !important;
}
.tabbrowser-tab .tab-close-button:hover { background-color: var(--om-control-hover-bg) !important; color: var(--om-fg-bright) !important; }
.tabbrowser-tab .tab-audio-button { color: var(--om-accent) !important; fill: currentColor !important; }
.tabbrowser-tab[soundplaying] .tab-label, .tabbrowser-tab[muted] .tab-label { color: var(--om-fg) !important; }
/* Scroll-to-selected-tab chip — small popup surface with live border paint */
.zen-workspace-scroll-to-tab {
  color: var(--om-popups-text) !important;
  border-width: var(--om-popups-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  box-shadow: none !important;
  background:
    linear-gradient(var(--om-popups-bg), var(--om-popups-bg)) padding-box,
    var(--om-popups-border-paint) border-box !important;
  padding: var(--om-control-padding-y) var(--om-control-padding-x) !important;
  gap: var(--om-space-sm) !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 600 !important;
  letter-spacing: 0.08em !important;
  text-transform: uppercase !important;
}
.zen-workspace-scroll-to-tab:hover { color: var(--om-fg-bright) !important; }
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
  height: calc(var(--om-control-height) + var(--om-space-md)) !important;
  min-height: calc(var(--om-control-height) + var(--om-space-md)) !important;
  max-height: calc(var(--om-control-height) + var(--om-space-md)) !important;
  margin: 0 calc(0px - var(--om-space-sm)) !important;
  width: calc(100% + var(--om-space-lg)) !important;
  padding: 0 var(--om-space-xl) !important;
  border-top: var(--om-space-hairline) solid var(--om-line-soft) !important;
  background-color: transparent !important;
  box-sizing: border-box !important;
}
#zen-sidebar-foot-buttons::before {
  content: "TABS " counter(om-tabs, decimal-leading-zero) !important;
  order: 1 !important;
  margin-inline-start: var(--om-space-lg) !important;
  font-size: var(--om-font-caption) !important;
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
  font-size: var(--om-font-caption) !important;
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
  width: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
  height: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
  min-width: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
  min-height: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
  padding: 0 !important;
  margin: 0 !important;
  box-sizing: border-box !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
  transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
}
#zen-sidebar-foot-buttons > .toolbarbutton-1:hover {
  background-color: var(--om-control-hover-bg) !important;
  border-width: var(--om-control-hover-border-width) !important;
  border-color: var(--om-control-hover-border) !important;
  color: var(--om-fg-bright) !important;
}
#zen-sidebar-foot-buttons > .toolbarbutton-1:is([open], [checked], [panelopen]) {
  background-color: var(--om-control-selected-bg) !important;
  border-width: var(--om-control-selected-border-width) !important;
  border-color: var(--om-control-selected-border) !important;
  color: var(--om-fg-bright) !important;
}
#zen-sidebar-foot-buttons > .toolbarbutton-1 .toolbarbutton-icon, #zen-sidebar-foot-buttons .toolbarbutton-badge-stack {
  color: inherit !important;
  fill: currentColor !important;
  -moz-context-properties: fill, fill-opacity !important;
}
#library-button-badge {
  background-color: var(--om-accent) !important;
  color: var(--om-bg-deep) !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 700 !important;
}
/* 13. Omnibox — lifted field, hairline border, accent focus rail */
#urlbar .urlbar-background { transition: background-color var(--om-ease), border-color var(--om-ease), box-shadow var(--om-ease) !important; }
#urlbar:not([breakout-extend]) .urlbar-background, #searchbar {
  background-color: var(--om-control-normal-bg) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius) !important;
  outline: none !important;
  box-shadow: none !important;
}
#urlbar:not([breakout-extend]):hover .urlbar-background {
  background-color: var(--om-control-hover-bg) !important;
  border-width: var(--om-control-hover-border-width) !important;
  border-color: var(--om-control-hover-border) !important;
}
#urlbar:not([breakout-extend]):focus-within .urlbar-background {
  background-color: var(--om-control-focus-bg) !important;
  border-width: var(--om-control-focus-border-width) !important;
  border-color: var(--om-control-focus-border) !important;
  box-shadow: none !important;
}
#urlbar[breakout-extend] .urlbar-background {
  border-width: var(--om-launcher-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  outline: none !important;
  box-shadow: none !important;
  background:
    linear-gradient(var(--om-launcher-bg), var(--om-launcher-bg)) padding-box,
    var(--om-launcher-border-paint) border-box !important;
}
#urlbar[breakout-extend] { box-shadow: none !important; --urlbar-container-height: calc(var(--om-control-height) + var(--om-space-huge) + var(--om-space-lg)) !important; --urlbar-margin-inline: var(--om-space-xl) !important; }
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
  font-size: var(--om-font-caption) !important;
  font-weight: 700 !important;
  letter-spacing: 0.18em !important;
  color: var(--om-accent) !important;
  opacity: 0.9 !important;
  pointer-events: none !important;
}
#urlbar[open][zen-floating-urlbar="true"] {
  width: 860px !important;
  max-width: calc(100vw - var(--om-space-huge) * 5 - var(--om-space-xxs) * 3) !important;
  min-width: 0 !important;
  top: 22vh !important;
}
#urlbar .urlbar-input {
  color: var(--om-fg-bright) !important;
  font-size: var(--om-font-body) !important;
  font-weight: 500 !important;
  letter-spacing: -0.01em !important;
  caret-color: var(--om-accent) !important;
}
#urlbar[breakout-extend] .urlbar-input { font-size: var(--om-font-title) !important; }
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
#urlbar .urlbar-input-box { padding-inline: var(--om-space-sm) !important; }
.urlbarView { color: var(--om-launcher-text) !important; background-color: transparent !important; padding: var(--om-space-md) 0 var(--om-space-lg) !important; }
.urlbarView-row {
  color: var(--om-launcher-text) !important;
  border-width: var(--om-launcher-selected-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  transition: background-color var(--om-ease), border-color var(--om-ease) !important;
}
.urlbarView-row:hover { background-color: var(--om-control-hover-bg) !important; border-color: var(--om-control-hover-border) !important; }
.urlbarView-row[selected] {
  border-color: transparent !important;
  background:
    linear-gradient(var(--om-launcher-selected-bg-flat), var(--om-launcher-selected-bg-flat)) padding-box,
    var(--om-launcher-selected-border-paint) border-box !important;
  box-shadow: none !important;
}
.urlbarView-row[selected] *, .urlbarView-row[selected] .urlbarView-title-separator::before { color: var(--om-launcher-selected-text) !important; }
.urlbarView-title {
  font-size: var(--om-font-subtitle) !important;
  font-weight: 500 !important;
  letter-spacing: -0.01em !important;
  color: var(--om-launcher-text) !important;
}
.urlbarView-row[selected] .urlbarView-title { color: var(--om-launcher-selected-text) !important; }
.urlbarView-url { font-size: var(--om-font-body-small) !important; letter-spacing: 0.01em !important; color: var(--om-fg-muted) !important; }
.urlbarView-row[selected] .urlbarView-url, .urlbarView-row[selected] .urlbarView-title-separator::before { color: var(--om-launcher-selected-text) !important; opacity: 0.85 !important; }
.urlbarView-title-separator::before { color: var(--om-fg-muted) !important; }
.urlbarView-action {
  font-size: var(--om-font-caption) !important;
  font-weight: 600 !important;
  letter-spacing: 0.06em !important;
  text-transform: uppercase !important;
  color: var(--om-fg-muted) !important;
}
.urlbarView-prettyName, .urlbarView-tabGroup, .urlbarView-shortcutContent {
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-fg-muted) !important;
  border-radius: var(--om-radius-small) !important;
  box-shadow: none !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 600 !important;
  letter-spacing: 0.05em !important;
  text-transform: uppercase !important;
}
.urlbarView-row[selected] .urlbarView-shortcutContent { color: var(--om-launcher-selected-text) !important; }
.urlbarView-row[selected] .urlbarView-favicon { fill: currentColor !important; stroke: currentColor !important; }
#urlbar-label-box, #urlbar-search-mode-indicator {
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-fg-bright) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius-small) !important;
  box-shadow: none !important;
}
#urlbar-search-mode-indicator-title { color: var(--om-fg-bright) !important; }
#zen-site-search-hint { color: var(--om-fg-muted) !important; opacity: 1 !important; }
#zen-site-search-hint kbd { background-color: var(--om-fill) !important; color: var(--om-fg) !important; }
.urlbar-input::selection { background-color: var(--om-selection) !important; color: var(--om-selection-fg) !important; }
/* 14. Menus, panels, popups, tooltips — panel cards use [popups],
   menu lists use [menu], all with the live gradient border paint. */
panel {
  --panel-background: var(--om-popups-bg) !important;
  --panel-background-color: var(--om-popups-bg) !important;
  --panel-color: var(--om-popups-text) !important;
  --panel-border-color: var(--om-popups-border) !important;
  --panel-separator-color: var(--om-line-soft) !important;
  --arrowpanel-background: var(--om-popups-bg) !important;
  --arrowpanel-color: var(--om-popups-text) !important;
  --arrowpanel-border-color: var(--om-popups-border) !important;
  --panel-border-radius: var(--om-radius) !important;
  --arrowpanel-border-radius: var(--om-radius) !important;
  font-size: var(--om-font-body) !important;
}
menupopup, #zen-folder-tabs-popup {
  --panel-background: var(--om-menu-bg) !important;
  --panel-background-color: var(--om-menu-bg) !important;
  --panel-color: var(--om-menu-text) !important;
  --panel-border-color: var(--om-menu-border) !important;
  --panel-separator-color: var(--om-line-soft) !important;
  --arrowpanel-background: var(--om-menu-bg) !important;
  --arrowpanel-color: var(--om-menu-text) !important;
  --arrowpanel-border-color: var(--om-menu-border) !important;
  --panel-border-radius: var(--om-radius) !important;
  --arrowpanel-border-radius: var(--om-radius) !important;
  font-size: var(--om-font-body) !important;
}
panel::part(content) {
  color: var(--om-popups-text) !important;
  border-width: var(--om-popups-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  background:
    linear-gradient(var(--om-popups-bg), var(--om-popups-bg)) padding-box,
    var(--om-popups-border-paint) border-box !important;
  box-shadow: none !important;
}
menupopup::part(content), #zen-folder-tabs-popup::part(content) {
  color: var(--om-menu-text) !important;
  border-width: var(--om-menu-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  background:
    linear-gradient(var(--om-menu-bg), var(--om-menu-bg)) padding-box,
    var(--om-menu-border-paint) border-box !important;
  box-shadow: none !important;
}
menupopup, #zen-folder-tabs-popup {
  background-color: var(--om-menu-bg) !important;
  color: var(--om-menu-text) !important;
  border-width: var(--om-menu-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  background:
    linear-gradient(var(--om-menu-bg), var(--om-menu-bg)) padding-box,
    var(--om-menu-border-paint) border-box !important;
  padding: var(--om-space-sm) !important;
}
menuitem, menu {
  color: var(--om-menu-text) !important;
  padding: var(--om-space-sm) var(--om-control-padding-x) !important;
  min-height: var(--om-popup-row-height) !important;
  border-width: var(--om-menu-selected-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  box-shadow: none !important;
  transition: background-color var(--om-ease), color var(--om-ease), border-color var(--om-ease) !important;
}
menuitem:hover, menu:hover, menuitem[_moz-menuactive="true"], menu[_moz-menuactive="true"] {
  color: var(--om-menu-selected-text) !important;
  border-color: transparent !important;
  background:
    linear-gradient(var(--om-menu-selected-bg-flat), var(--om-menu-selected-bg-flat)) padding-box,
    var(--om-menu-selected-border-paint) border-box !important;
  box-shadow: none !important;
}
menuitem[disabled="true"], menu[disabled="true"] { color: var(--om-fg-muted) !important; opacity: 0.55 !important; }
menuitem .menu-accel, menuitem .menu-accel-container, menu .menu-accel {
  font-size: var(--om-font-caption) !important;
  letter-spacing: 0.02em !important;
  color: var(--om-fg-muted) !important;
}
menuitem:hover .menu-accel, menuitem[_moz-menuactive="true"] .menu-accel { color: var(--om-menu-selected-text) !important; }
menuseparator {
  -moz-appearance: none !important;
  appearance: none !important;
  background-color: var(--om-line-soft) !important;
  border: none !important;
  padding: 0 !important;
  min-height: var(--om-space-hairline) !important;
  max-height: var(--om-space-hairline) !important;
  height: var(--om-space-hairline) !important;
  margin: var(--om-space-sm) var(--om-space-md) !important;
  opacity: 1 !important;
}
.subviewbutton {
  color: var(--om-menu-text) !important;
  min-height: var(--om-popup-row-height) !important;
  border-width: var(--om-menu-selected-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  transition: background-color var(--om-ease), color var(--om-ease), border-color var(--om-ease) !important;
}
.subviewbutton:hover:not([disabled]), .subviewbutton[open], .subviewbutton[checked] {
  color: var(--om-menu-selected-text) !important;
  border-width: var(--om-menu-selected-border-width) !important;
  border-color: transparent !important;
  background:
    linear-gradient(var(--om-menu-selected-bg-flat), var(--om-menu-selected-bg-flat)) padding-box,
    var(--om-menu-selected-border-paint) border-box !important;
  box-shadow: none !important;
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
  font-size: var(--om-font-caption) !important;
  font-weight: 600 !important;
  letter-spacing: 0.02em !important;
  color: var(--om-fg-muted) !important;
}
tooltip, tooltip::part(content) {
  color: var(--om-tooltip-text) !important;
  border-width: var(--om-tooltip-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  background:
    linear-gradient(var(--om-tooltip-bg), var(--om-tooltip-bg)) padding-box,
    var(--om-tooltip-border-paint) border-box !important;
  box-shadow: none !important;
}
tooltip {
  font-size: var(--om-font-body-small) !important;
  padding: var(--om-control-padding-y) var(--om-control-padding-x) !important;
}
/* App-menu sync promo & update banners — native [popups] cards */
#appMenu-fxa-sign-in-promo, #PanelUI-fxa-menu-sign-in-promo, .panel-banner-item {
  color: var(--om-popups-text) !important;
  border-width: var(--om-popups-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  background:
    linear-gradient(var(--om-popups-bg), var(--om-popups-bg)) padding-box,
    var(--om-popups-border-paint) border-box !important;
  box-shadow: none !important;
}
#appMenu-fxa-sign-in-promo .fxa-menu-sign-in-promo-heading, #PanelUI-fxa-menu-sign-in-promo .fxa-menu-sign-in-promo-heading {
  color: var(--om-fg-bright) !important;
  font-weight: 600 !important;
}
#appMenu-fxa-sign-in-promo .fxa-menu-sign-in-promo-link, #PanelUI-fxa-menu-sign-in-promo .fxa-menu-sign-in-promo-link {
  color: var(--om-accent) !important;
  text-decoration: underline !important;
  text-underline-offset: var(--om-space-xxs) !important;
}
#appMenu-fxa-sign-in-promo .fxa-menu-sign-in-promo-link:hover, #PanelUI-fxa-menu-sign-in-promo .fxa-menu-sign-in-promo-link:hover {
  color: var(--om-fg-bright) !important;
}
.panel-banner-item:hover {
  color: var(--om-control-hover-color) !important;
  border-color: transparent !important;
  background:
    linear-gradient(var(--om-popups-bg), var(--om-popups-bg)) padding-box,
    var(--om-popups-border-paint) border-box !important;
}
#appMenu-update-banner-title, .appMenu-update-banner-title { color: var(--om-fg-bright) !important; font-weight: 600 !important; }
#appMenu-update-banner-description, .appMenu-update-banner-description { color: var(--om-fg-muted) !important; }
/* Library panel — an Omarchy rail + empty-state canvas on live shell tokens */
#zen-library-panel {
  background-color: var(--om-bg) !important;
  color: var(--om-fg) !important;
  border-right: var(--om-space-hairline) solid var(--om-edge) !important;
}
#zen-library-side {
  background-color: var(--om-surface) !important;
  border-right: var(--om-space-hairline) solid var(--om-line-soft) !important;
  justify-content: flex-start !important;
}
#zen-library-header {
  display: flex !important;
  align-items: center !important;
  height: calc(var(--om-control-height) + var(--om-space-xxxl) + var(--om-space-xxs)) !important;
  min-height: calc(var(--om-control-height) + var(--om-space-xxxl) + var(--om-space-xxs)) !important;
  padding: 0 var(--om-space-xxl) !important;
  box-sizing: border-box !important;
  border-bottom: var(--om-space-hairline) solid var(--om-line-soft) !important;
  &::before {
    content: "LIBRARY" !important;
    font-size: var(--om-font-caption) !important;
    font-weight: 700 !important;
    letter-spacing: 0.16em !important;
    color: var(--om-accent) !important;
  }
}
#zen-library-sidebar-tabs {
  height: auto !important;
  min-height: 0 !important;
  margin: 0 !important;
  padding: var(--om-space-lg) !important;
  gap: var(--om-space-xxs) !important;
  justify-content: flex-start !important;
  overflow-y: auto !important;
}
.zen-library-tab {
  --zen-library-sprite-size: var(--om-font-icon-large) !important;
  margin: 0 !important;
  height: calc(var(--om-control-height) + var(--om-space-sm)) !important;
  min-height: calc(var(--om-control-height) + var(--om-space-sm)) !important;
  padding: 0 var(--om-control-padding-y) !important;
  flex-direction: row !important;
  justify-content: flex-start !important;
  align-items: center !important;
  gap: var(--om-space-md) !important;
  box-sizing: border-box !important;
  color: var(--om-fg-muted) !important;
  transition: background-color var(--om-ease), color var(--om-ease) !important;
  &::before {
    border-radius: var(--om-radius) !important;
    background: transparent !important;
    transition: background-color var(--om-ease), box-shadow var(--om-ease) !important;
  }
  &:hover { color: var(--om-fg-bright) !important; }
  &:hover::before {
    background: var(--om-control-hover-bg) !important;
    box-shadow: inset 0 0 0 var(--om-control-normal-border-width) var(--om-control-hover-border) !important;
  }
  &[active] { color: var(--om-accent) !important; }
  &[active]::before {
    background: var(--om-control-selected-bg) !important;
    box-shadow: inset var(--om-space-xxs) 0 0 0 var(--om-control-selected-border) !important;
  }
  & label {
    text-align: left !important;
    font-size: var(--om-font-caption) !important;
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
    --zen-library-tab-icon-fill: var(--om-fg-faint) !important;
  }
  &[active] .zen-library-tab-icon-image {
    --zen-library-tab-icon-fill: var(--om-accent-soft) !important;
  }
}
#zen-library-footer {
  margin-top: auto !important;
  height: calc(var(--om-control-height) + var(--om-space-lg) + var(--om-space-md)) !important;
  min-height: calc(var(--om-control-height) + var(--om-space-lg) + var(--om-space-md)) !important;
  padding: 0 var(--om-space-lg) !important;
  align-items: center !important;
  box-sizing: border-box !important;
  border-top: var(--om-space-hairline) solid var(--om-line-soft) !important;
  .toolbarbutton-1 {
    width: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
    height: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
    min-width: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
    min-height: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
    padding: 0 !important;
    border-width: var(--om-control-normal-border-width) !important;
    border-style: solid !important;
    border-color: transparent !important;
    border-radius: var(--om-radius) !important;
    color: var(--om-fg-muted) !important;
    fill: currentColor !important;
    transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
    &:hover {
      background-color: var(--om-control-hover-bg) !important;
      border-width: var(--om-control-hover-border-width) !important;
      border-color: var(--om-control-hover-border) !important;
      color: var(--om-fg-bright) !important;
    }
    .toolbarbutton-icon {
      width: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
      height: calc(var(--om-font-icon) + var(--om-space-xxs)) !important;
      fill: currentColor !important;
      color: inherit !important;
    }
  }
}
#zen-library-content { background-color: var(--om-bg) !important; }
.zen-library-search-top {
  padding: var(--om-space-xl) var(--om-space-xxl) var(--om-space-lg) !important;
  border-bottom: var(--om-space-hairline) solid var(--om-line-soft) !important;
}
.zen-library-search-header, .zen-library-filter-header { gap: var(--om-space-md) !important; }
.zen-library-search-box, .zen-library-filter-button {
  height: var(--om-control-height) !important;
  padding: 0 var(--om-control-padding-x) !important;
  gap: var(--om-control-gap) !important;
  box-sizing: border-box !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius) !important;
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-fg) !important;
  font-size: var(--om-font-body-small) !important;
  transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
}
.zen-library-search-box { flex: 1 !important; min-width: 0 !important; }
.zen-library-search-box:hover, .zen-library-filter-button:hover {
  background-color: var(--om-control-hover-bg) !important;
  border-width: var(--om-control-hover-border-width) !important;
  border-color: var(--om-control-hover-border) !important;
  color: var(--om-control-hover-color) !important;
}
.zen-library-search-box:focus-within {
  background-color: var(--om-control-focus-bg) !important;
  border-width: var(--om-control-focus-border-width) !important;
  border-color: var(--om-control-focus-border) !important;
}
.zen-library-search-box img, .zen-library-filter-button img {
  width: calc(var(--om-font-icon-small) + var(--om-space-xxs)) !important;
  height: calc(var(--om-font-icon-small) + var(--om-space-xxs)) !important;
  opacity: 0.75 !important;
  color: var(--om-fg-muted) !important;
  fill: currentColor !important;
}
.zen-library-search-box input {
  flex: 1 !important;
  font-size: var(--om-font-body-small) !important;
  letter-spacing: 0 !important;
  color: var(--om-fg) !important;
  &::placeholder { color: var(--om-fg-muted) !important; opacity: 1 !important; }
}
.zen-library-filter-button {
  flex: 0 0 auto !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 700 !important;
  letter-spacing: 0.08em !important;
  text-transform: uppercase !important;
  color: var(--om-fg) !important;
}
.zen-library-filter-header h2 {
  margin: 0 !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 700 !important;
  letter-spacing: 0.12em !important;
  text-transform: uppercase !important;
  color: var(--om-accent) !important;
}
.zen-library-filter-done {
  height: var(--om-control-height) !important;
  padding: 0 var(--om-control-padding-x) !important;
  border-width: var(--om-control-selected-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-selected-border) !important;
  border-radius: var(--om-radius) !important;
  background-color: var(--om-control-selected-bg) !important;
  color: var(--om-control-selected-color) !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 700 !important;
  letter-spacing: 0.08em !important;
  text-transform: uppercase !important;
}
.zen-library-search-results { padding: 0 var(--om-space-xl) var(--om-space-xl) !important; }
.zen-library-empty {
  padding: calc(var(--om-space-huge) * 3) 0 !important;
  opacity: 1 !important;
  color: var(--om-fg-muted) !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 600 !important;
  letter-spacing: 0.12em !important;
  text-transform: uppercase !important;
  text-align: center !important;
  &::before {
    content: "" !important;
    display: block !important;
    width: var(--om-space-hairline) !important;
    height: calc(var(--om-space-xxxl) * 2) !important;
    margin: 0 auto var(--om-space-huge) !important;
    background: var(--om-line-strong) !important;
  }
  &::after {
    content: "" !important;
    display: block !important;
    width: calc(var(--om-space-huge) * 3 + var(--om-space-xl)) !important;
    height: var(--om-space-hairline) !important;
    margin: var(--om-space-huge) auto 0 !important;
    background: var(--om-line) !important;
  }
}
.zen-library-group h3 {
  margin: var(--om-space-xxxl) var(--om-space-lg) var(--om-space-md) !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 700 !important;
  letter-spacing: 0.14em !important;
  text-transform: uppercase !important;
  color: var(--om-fg-muted) !important;
  opacity: 1 !important;
}
.zen-library-row {
  padding: var(--om-space-lg) var(--om-space-xl) !important;
  gap: var(--om-space-xl) !important;
  border-radius: var(--om-radius) !important;
  border-bottom: var(--om-space-hairline) solid var(--om-line-soft) !important;
  &:hover {
    background-color: var(--om-control-hover-bg) !important;
    border-bottom-color: var(--om-control-hover-border) !important;
  }
}
.zen-library-row-icon { border-radius: var(--om-radius-small) !important; }
.zen-library-row-title { font-size: var(--om-font-body-small) !important; font-weight: 500 !important; color: var(--om-fg) !important; }
.zen-library-row-subtitle { font-size: var(--om-font-caption) !important; color: var(--om-fg-muted) !important; opacity: 1 !important; }
.zen-library-visit-url { font-size: var(--om-font-caption) !important; color: var(--om-fg-muted) !important; }
.zen-library-filter-chip {
  height: calc(var(--om-control-height) - var(--om-space-xxs)) !important;
  padding: 0 var(--om-space-lg) !important;
  gap: var(--om-space-sm) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius-small) !important;
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-fg) !important;
  font-size: var(--om-font-caption) !important;
  &:hover {
    background-color: var(--om-control-hover-bg) !important;
    border-width: var(--om-control-hover-border-width) !important;
    border-color: var(--om-control-hover-border) !important;
    color: var(--om-fg-bright) !important;
  }
  &[active] {
    background-color: var(--om-control-selected-bg) !important;
    border-width: var(--om-control-selected-border-width) !important;
    border-color: var(--om-control-selected-border) !important;
    color: var(--om-control-selected-color) !important;
  }
  img {
    width: var(--om-font-icon-small) !important;
    height: var(--om-font-icon-small) !important;
  }
}
/* Find bar — native TextField tokens matching the omnibox */
findbar {
  background-color: var(--om-surface) !important;
  color: var(--om-fg) !important;
  border-top: var(--om-space-hairline) solid var(--om-line-soft) !important;
}
.findbar-textbox {
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-fg) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius) !important;
  font-size: var(--om-font-body) !important;
  min-height: var(--om-control-height) !important;
  padding-inline: var(--om-control-padding-x) !important;
  outline: none !important;
}
.findbar-textbox:focus {
  background-color: var(--om-control-focus-bg) !important;
  border-width: var(--om-control-focus-border-width) !important;
  border-color: var(--om-control-focus-border) !important;
}
.findbar-textbox::placeholder { color: var(--om-fg-muted) !important; opacity: 1 !important; }
findbar checkbox, findbar label { color: var(--om-fg) !important; font-size: var(--om-font-body) !important; }
/* Hovered-link status chip — native [tooltip] surface */
#statuspanel {
  padding: 0 !important;
  margin: 0 !important;
  max-width: 64vw !important;
  pointer-events: none !important;
  z-index: 10000 !important;
}
#statuspanel-label {
  margin: 0 !important;
  padding: var(--om-control-padding-y) var(--om-control-padding-x) !important;
  color: var(--om-tooltip-text) !important;
  border-width: var(--om-tooltip-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  background:
    linear-gradient(var(--om-tooltip-bg), var(--om-tooltip-bg)) padding-box,
    var(--om-tooltip-border-paint) border-box !important;
  box-shadow: none !important;
  font-size: var(--om-font-caption) !important;
  letter-spacing: 0.01em !important;
  text-shadow: none !important;
  opacity: 1 !important;
  backdrop-filter: none !important;
}
/* 15. Selection, scrollbars, focus */
::selection { background-color: var(--om-selection) !important; color: var(--om-selection-fg) !important; }
:root { scrollbar-color: var(--om-accent-soft) transparent !important; scrollbar-width: thin !important; }
#nav-bar toolbarbutton:focus-visible, #zen-sidebar-foot-buttons toolbarbutton:focus-visible, #zen-sidebar-top-buttons toolbarbutton:focus-visible, .zen-current-workspace-indicator:focus-visible, .zen-workspaces-actions:focus-visible, .tabbrowser-tab:focus-visible .tab-background, .zen-workspace-pinned-tabs-section > .tabbrowser-tab:focus-visible, .subviewbutton:focus-visible, menuitem:focus-visible, menu:focus-visible, button:focus-visible {
  outline: var(--om-space-xxs) solid var(--om-accent) !important;
  outline-offset: calc(0px - var(--om-space-xxs)) !important;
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
  .zen-workspace-normal-tabs-section { padding: var(--om-space-sm) var(--om-space-md) !important; }
  .tabbrowser-tab .tab-content { padding: 0 !important; justify-content: center !important; }
  .tabbrowser-tab .tab-close-button { display: none !important; }
  #zen-sidebar-foot-buttons {
    height: auto !important;
    min-height: 0 !important;
    max-height: none !important;
    flex-direction: column !important;
    align-items: center !important;
    justify-content: flex-start !important;
    padding: var(--om-space-sm) 0 0 !important;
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

/* 18. Omarchy web-app manager and fresh-profile first-run page */
#zen-omarchy-manager-panel::part(content) {
  padding: 0 !important;
  overflow: hidden !important;
}
.omarchy-panel-root {
  width: 620px !important;
  max-width: min(620px, 88vw) !important;
  max-height: min(72vh, 720px) !important;
  overflow: auto !important;
  padding: var(--om-panel-padding) !important;
  display: flex !important;
  flex-direction: column !important;
  gap: var(--om-panel-gap) !important;
  background-color: var(--om-popups-bg) !important;
  color: var(--om-popups-text) !important;
  font-family: var(--om-font-ui) !important;
  font-size: var(--om-font-body) !important;
}
.omarchy-panel-header {
  display: flex !important;
  align-items: flex-start !important;
  justify-content: space-between !important;
  gap: var(--om-space-md) !important;
}
.omarchy-kicker,
.omarchy-card-label,
.zen-omarchy-first-run-kicker,
.zen-omarchy-first-run-section-label {
  color: var(--om-accent) !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 700 !important;
  letter-spacing: 0.12em !important;
  text-transform: uppercase !important;
}
.omarchy-panel-title {
  margin: var(--om-space-xxs) 0 var(--om-space-xs) !important;
  color: var(--om-fg-bright) !important;
  font-size: var(--om-font-title) !important;
  font-weight: 700 !important;
  line-height: 1.2 !important;
}
.omarchy-panel-subtitle {
  margin: 0 !important;
  color: var(--om-fg-muted) !important;
  font-size: var(--om-font-body-small) !important;
  line-height: 1.45 !important;
  max-width: 46ch !important;
}
.omarchy-card {
  display: flex !important;
  flex-direction: column !important;
  gap: var(--om-space-sm) !important;
  padding: var(--om-space-md) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-line-soft) !important;
  border-radius: var(--om-radius) !important;
  background-color: var(--om-control-normal-bg) !important;
}
.omarchy-current-url {
  color: var(--om-fg) !important;
  font-size: var(--om-font-body-small) !important;
  line-height: 1.4 !important;
  word-break: break-all !important;
  user-select: text !important;
}
.omarchy-button-row {
  display: flex !important;
  flex-wrap: wrap !important;
  align-items: center !important;
  gap: var(--om-space-sm) !important;
}
.omarchy-button {
  appearance: none !important;
  min-height: var(--om-control-height) !important;
  padding: var(--om-control-padding-y) var(--om-control-padding-x) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius) !important;
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-control-normal-color) !important;
  font-family: var(--om-font-ui) !important;
  font-size: var(--om-font-body-small) !important;
  line-height: 1 !important;
  cursor: pointer !important;
  transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
}
.omarchy-button:hover:not([disabled]),
.omarchy-button:focus-visible {
  background-color: var(--om-control-hover-bg) !important;
  border-color: var(--om-control-hover-border) !important;
  color: var(--om-control-hover-color) !important;
  outline: none !important;
}
.omarchy-button:focus-visible {
  box-shadow: 0 0 0 var(--om-space-xxs) var(--om-accent-soft) !important;
}
.omarchy-button[disabled] {
  opacity: 0.5 !important;
  cursor: default !important;
}
.omarchy-button-primary {
  background-color: var(--om-control-selected-bg) !important;
  border-color: var(--om-control-selected-border) !important;
  color: var(--om-control-selected-color) !important;
}
.omarchy-button-primary:hover:not([disabled]) {
  background-color: var(--om-control-hover-bg) !important;
  border-color: var(--om-accent) !important;
  color: var(--om-fg-bright) !important;
}
.omarchy-button-ghost {
  background-color: transparent !important;
  border-color: transparent !important;
  color: var(--om-fg-muted) !important;
}
.omarchy-button-ghost:hover:not([disabled]) {
  background-color: var(--om-control-hover-bg) !important;
  color: var(--om-fg-bright) !important;
}
.omarchy-button-danger {
  color: var(--om-fg) !important;
  border-color: var(--om-line) !important;
}
.omarchy-button-danger:hover:not([disabled]) {
  border-color: var(--om-accent) !important;
  color: var(--om-accent) !important;
}
.omarchy-status {
  padding: var(--om-space-sm) var(--om-space-md) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius) !important;
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-fg-bright) !important;
  font-size: var(--om-font-body-small) !important;
  line-height: 1.4 !important;
}
.omarchy-status[hidden] { display: none !important; }
.omarchy-status-error {
  border-color: var(--om-accent) !important;
  color: var(--om-accent) !important;
}
.omarchy-app-list {
  display: flex !important;
  flex-direction: column !important;
  gap: var(--om-space-xs) !important;
}
.omarchy-empty {
  padding: var(--om-space-lg) var(--om-space-md) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: dashed !important;
  border-color: var(--om-line) !important;
  border-radius: var(--om-radius) !important;
  color: var(--om-fg-muted) !important;
  font-size: var(--om-font-body-small) !important;
  text-align: center !important;
}
.omarchy-app-row {
  display: flex !important;
  align-items: center !important;
  gap: var(--om-space-md) !important;
  padding: var(--om-space-sm) var(--om-space-md) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  background-color: transparent !important;
  transition: background-color var(--om-ease), border-color var(--om-ease) !important;
}
.omarchy-app-row:hover {
  background-color: var(--om-control-hover-bg) !important;
  border-color: var(--om-line-soft) !important;
}
.omarchy-app-icon {
  display: flex !important;
  align-items: center !important;
  justify-content: center !important;
  flex: 0 0 auto !important;
  width: calc(var(--om-control-height) * 1.25) !important;
  height: calc(var(--om-control-height) * 1.25) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius) !important;
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-accent) !important;
  font-weight: 700 !important;
  font-size: var(--om-font-subtitle) !important;
}
.omarchy-app-info {
  display: flex !important;
  flex-direction: column !important;
  gap: var(--om-space-xxs) !important;
  flex: 1 1 auto !important;
  min-width: 0 !important;
}
.omarchy-app-name {
  color: var(--om-fg-bright) !important;
  font-size: var(--om-font-body) !important;
  font-weight: 600 !important;
  white-space: nowrap !important;
  overflow: hidden !important;
  text-overflow: ellipsis !important;
}
.omarchy-app-url {
  color: var(--om-fg-muted) !important;
  font-size: var(--om-font-caption) !important;
  white-space: nowrap !important;
  overflow: hidden !important;
  text-overflow: ellipsis !important;
}
.omarchy-app-system { opacity: 0.72 !important; }

#zen-omarchy-first-run {
  position: fixed !important;
  inset: 0 !important;
  z-index: 2147483647 !important;
  display: flex !important;
  align-items: center !important;
  justify-content: center !important;
  padding: var(--om-space-xl) !important;
  background-color: var(--om-bg-deep) !important;
  color: var(--om-fg) !important;
  font-family: var(--om-font-ui) !important;
  overflow: auto !important;
}
.zen-omarchy-first-run-card {
  width: min(760px, 100%) !important;
  max-height: 90vh !important;
  overflow: auto !important;
  display: flex !important;
  flex-direction: column !important;
  gap: var(--om-space-lg) !important;
  padding: calc(var(--om-panel-padding) * 1.5) !important;
  border-width: var(--om-popups-border-width) !important;
  border-style: solid !important;
  border-color: transparent !important;
  border-radius: var(--om-radius) !important;
  background:
    linear-gradient(var(--om-popups-bg), var(--om-popups-bg)) padding-box,
    var(--om-popups-border-paint) border-box !important;
  color: var(--om-popups-text) !important;
}
.zen-omarchy-first-run-top {
  display: flex !important;
  flex-direction: column !important;
  gap: var(--om-space-xs) !important;
}
.zen-omarchy-first-run-title {
  margin: 0 !important;
  color: var(--om-fg-bright) !important;
  font-size: var(--om-font-heading) !important;
  font-weight: 700 !important;
  line-height: 1.15 !important;
}
.zen-omarchy-first-run-lead {
  margin: 0 !important;
  max-width: 62ch !important;
  color: var(--om-fg) !important;
  font-size: var(--om-font-subtitle) !important;
  line-height: 1.5 !important;
}
.zen-omarchy-first-run-swatches {
  display: flex !important;
  gap: var(--om-space-sm) !important;
}
.zen-omarchy-first-run-swatch {
  width: 100% !important;
  height: var(--om-space-lg) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-line) !important;
  border-radius: var(--om-radius-small) !important;
}
.omarchy-swatch-bg { background-color: var(--om-bg) !important; }
.omarchy-swatch-surface { background-color: var(--om-surface) !important; }
.omarchy-swatch-accent { background-color: var(--om-accent) !important; }
.omarchy-swatch-fg { background-color: var(--om-fg-bright) !important; }
.zen-omarchy-first-run-keys {
  display: grid !important;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)) !important;
  gap: var(--om-space-sm) var(--om-space-lg) !important;
}
.zen-omarchy-first-run-key {
  display: flex !important;
  align-items: center !important;
  gap: var(--om-space-sm) !important;
  min-width: 0 !important;
}
.zen-omarchy-first-run-kbd {
  flex: 0 0 auto !important;
  min-width: 108px !important;
  padding: var(--om-control-padding-y) var(--om-space-sm) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius-small) !important;
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-accent) !important;
  font-size: var(--om-font-caption) !important;
  font-weight: 600 !important;
  text-align: center !important;
  white-space: nowrap !important;
}
.zen-omarchy-first-run-key-label {
  color: var(--om-fg) !important;
  font-size: var(--om-font-body-small) !important;
  line-height: 1.35 !important;
}
.zen-omarchy-first-run-copy {
  margin: 0 !important;
  max-width: 62ch !important;
  color: var(--om-fg-muted) !important;
  font-size: var(--om-font-body-small) !important;
  line-height: 1.5 !important;
}
.zen-omarchy-first-run-actions {
  display: flex !important;
  flex-wrap: wrap !important;
  gap: var(--om-space-sm) !important;
}
.zen-omarchy-first-run-button {
  appearance: none !important;
  min-height: var(--om-control-height) !important;
  padding: var(--om-control-padding-y) var(--om-control-padding-x) !important;
  border-width: var(--om-control-normal-border-width) !important;
  border-style: solid !important;
  border-color: var(--om-control-normal-border) !important;
  border-radius: var(--om-radius) !important;
  background-color: var(--om-control-normal-bg) !important;
  color: var(--om-control-normal-color) !important;
  font-family: var(--om-font-ui) !important;
  font-size: var(--om-font-body-small) !important;
  cursor: pointer !important;
  transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
}
.zen-omarchy-first-run-button:hover,
.zen-omarchy-first-run-button:focus-visible {
  background-color: var(--om-control-hover-bg) !important;
  border-color: var(--om-control-hover-border) !important;
  color: var(--om-control-hover-color) !important;
  outline: none !important;
}
.zen-omarchy-first-run-button-primary {
  background-color: var(--om-control-selected-bg) !important;
  border-color: var(--om-control-selected-border) !important;
  color: var(--om-control-selected-color) !important;
}
.zen-omarchy-first-run-button-primary:hover,
.zen-omarchy-first-run-button-primary:focus-visible {
  background-color: var(--om-control-hover-bg) !important;
  border-color: var(--om-accent) !important;
  color: var(--om-fg-bright) !important;
}
.zen-omarchy-first-run-foot {
  color: var(--om-fg-muted) !important;
  font-size: var(--om-font-caption) !important;
  line-height: 1.4 !important;
}

/* Tab-modal dialogs (alert/confirm/prompt, permissions, print preview) are
   children of browser.xhtml. Their inner documents carry the Omarchy tokens;
   this themes the XUL wrapper and removes Zen's default dialog shadow. */
.dialogOverlay > .dialogBox,
.dialogBox.printDialogBox,
.dialogOverlay .dialogFrame {
  background-color: var(--om-bg) !important;
  color: var(--om-fg) !important;
}
.dialogOverlay > .dialogBox {
  border: 1px solid var(--om-line) !important;
  border-radius: var(--om-radius) !important;
  box-shadow: none !important;
}
