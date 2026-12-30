/* Zen Omarchy · new tab canvas — ink, monogram mark, keyboard cues */
@-moz-document url("about:newtab"), url("about:home") {
  /* omarchy-remote:newtab:start */
  :root {
    --om-bg: {{ background }} !important;
    --om-fg: {{ foreground }} !important;
    --om-fg-bright: {{ bright_foreground }} !important;
    --om-fg-muted: {{ muted }} !important;
    --om-fg-soft: {{ om_fg_soft }} !important;
    --om-accent: {{ accent }} !important;
    --om-accent-soft: {{ om_accent_soft }} !important;
    --om-radius: {{ om_radius }} !important;
    --om-radius-small: {{ om_radius_small }} !important;
    --om-font-ui: {{ om_font_family }} !important;
    --om-font-caption: {{ om_font_caption }} !important;
    --om-font-body-small: {{ om_font_body_small }} !important;
    --om-font-body: {{ om_font_body }} !important;
    --om-space-hairline: {{ om_space_hairline }} !important;
    --om-space-xxs: {{ om_space_xxs }} !important;
    --om-space-xs: {{ om_space_xs }} !important;
    --om-space-sm: {{ om_space_sm }} !important;
    --om-space-md: {{ om_space_md }} !important;
    --om-space-lg: {{ om_space_lg }} !important;
    --om-space-xl: {{ om_space_xl }} !important;
    --om-space-xxl: {{ om_space_xxl }} !important;
    --om-space-xxxl: {{ om_space_xxxl }} !important;
    --om-space-huge: {{ om_space_huge }} !important;
    --om-mark-w: calc(var(--om-space-huge) * 16 + var(--om-space-xxl)) !important;
    --om-mark-h: calc(var(--om-space-huge) * 4 - var(--om-space-xxs)) !important;
    --om-mark-top: 40% !important;
    --om-cue-top: calc(var(--om-mark-top) + var(--om-space-huge) * 2 + var(--om-space-lg)) !important;
    --om-keys-top: calc(var(--om-cue-top) + var(--om-space-huge) * 3 + var(--om-space-xxxl) + var(--om-space-sm)) !important;
  }
  html, body {
    background: var(--om-bg) !important;
    color: var(--om-fg) !important;
    font-family: var(--om-font-ui) !important;
    font-variant-ligatures: none !important;
  }
  html { position: relative !important; height: 100% !important; color-scheme: dark !important; }
  body.activity-stream:has(#root:empty) {
    position: relative !important;
    margin: 0 !important;
    min-height: 100vh !important;
    overflow: hidden !important;
  }
  /* Omarchy wordmark — the real mark, tinted with the theme accent. */
  body.activity-stream:has(#root:empty) #root::before {
    content: "" !important;
    position: absolute !important;
    left: 50% !important;
    top: var(--om-mark-top) !important;
    width: var(--om-mark-w) !important;
    height: var(--om-mark-h) !important;
    background-color: var(--om-accent) !important;
    opacity: 0.94 !important;
    -webkit-mask-image: url("data:image/svg+xml,%3Csvg%20fill%3D%22none%22%20height%3D%22285%22%20viewBox%3D%220%200%201215%20285%22%20width%3D%221215%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cg%20fill%3D%22black%22%3E%3Cpath%20clip-rule%3D%22evenodd%22%20d%3D%22m720%20120h-15v15h-14.998v14.999l-60.002.001v15.002l90-.002v.002h.002l-.002%2089.998h-15v15h-13v15h-17v-89.998h-45v90l-45-.002v-89.998h-14.998v-30h14.998v-15.002h-14.998v-30.001h14.998v-75h15v-14.997h15v-15.002h105.002zm-90-.001h45v-74.997h-45z%22%20fill-rule%3D%22evenodd%22%2F%3E%3Cpath%20clip-rule%3D%22evenodd%22%20d%3D%22m105%2030.002h15v14.997h15v180.001h-15v15h-15v15.002h-75v-15.002h-15v-15h-15v-180.001h15v-14.997h15v-15.002h75zm-60%20194.998h45v-179.998h-45z%22%20fill-rule%3D%22evenodd%22%2F%3E%3Cpath%20d%3D%22m300%2015h60v15h15v14.999h15v180.001h-15v15h-15v15h-15l-.004-209.998h-44.994v-.002h-.002v210.002h-45v-210h-44.998v179.997h-.002v30.003h-15v-15.002h-15v-15h-14.998v-180.001h14.998v-14.999h15v-15h60v-15h45z%22%2F%3E%3Cpath%20clip-rule%3D%22evenodd%22%20d%3D%22m555%20225h-15v15h-15v15h-15v-105.001l-44.998.001v105.002h-45.002v-105.002h-15v-30.001h15v-75h15.002v-14.997h15v-15.002h105zm-89.998-105.001h44.998v-74.997h-44.998z%22%20fill-rule%3D%22evenodd%22%2F%3E%3Cpath%20d%3D%22m885%2075h-15v15h-15v15h-15v-59.998h-45v179.998h45v-59.998h15v14.997h15v15.001h15v30h-15v15h-15v15.002l-105-.002v-210.001h14.998v-14.997h15.002v-15.002h105z%22%2F%3E%3Cpath%20d%3D%22m960%20119.999h45v-104.999h15v15h15v14.999h15v75.001h15v15h-15v90h-15v15h-15v15h-15v-105h-45v105.002l-45-.002v-105h-30v-15h15v-15.001h15v-75h15v-14.997h15v-15.002h15z%22%2F%3E%3Cpath%20d%3D%22m1125%20119.999h45v-104.999h15v15h15v15h15v180h-15v15h-15v15.002l-75-.002v-15h-15v-15h-15v-45.001h15v-14.997-.002h30v60h45v-75h-90v-105.001h15v-14.997h15v-15.002h15z%22%2F%3E%3C%2Fg%3E%3C%2Fsvg%3E%0A") !important;
    -webkit-mask-position: center !important;
    -webkit-mask-repeat: no-repeat !important;
    -webkit-mask-size: contain !important;
    mask-image: url("data:image/svg+xml,%3Csvg%20fill%3D%22none%22%20height%3D%22285%22%20viewBox%3D%220%200%201215%20285%22%20width%3D%221215%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cg%20fill%3D%22black%22%3E%3Cpath%20clip-rule%3D%22evenodd%22%20d%3D%22m720%20120h-15v15h-14.998v14.999l-60.002.001v15.002l90-.002v.002h.002l-.002%2089.998h-15v15h-13v15h-17v-89.998h-45v90l-45-.002v-89.998h-14.998v-30h14.998v-15.002h-14.998v-30.001h14.998v-75h15v-14.997h15v-15.002h105.002zm-90-.001h45v-74.997h-45z%22%20fill-rule%3D%22evenodd%22%2F%3E%3Cpath%20clip-rule%3D%22evenodd%22%20d%3D%22m105%2030.002h15v14.997h15v180.001h-15v15h-15v15.002h-75v-15.002h-15v-15h-15v-180.001h15v-14.997h15v-15.002h75zm-60%20194.998h45v-179.998h-45z%22%20fill-rule%3D%22evenodd%22%2F%3E%3Cpath%20d%3D%22m300%2015h60v15h15v14.999h15v180.001h-15v15h-15v15h-15l-.004-209.998h-44.994v-.002h-.002v210.002h-45v-210h-44.998v179.997h-.002v30.003h-15v-15.002h-15v-15h-14.998v-180.001h14.998v-14.999h15v-15h60v-15h45z%22%2F%3E%3Cpath%20clip-rule%3D%22evenodd%22%20d%3D%22m555%20225h-15v15h-15v15h-15v-105.001l-44.998.001v105.002h-45.002v-105.002h-15v-30.001h15v-75h15.002v-14.997h15v-15.002h105zm-89.998-105.001h44.998v-74.997h-44.998z%22%20fill-rule%3D%22evenodd%22%2F%3E%3Cpath%20d%3D%22m885%2075h-15v15h-15v15h-15v-59.998h-45v179.998h45v-59.998h15v14.997h15v15.001h15v30h-15v15h-15v15.002l-105-.002v-210.001h14.998v-14.997h15.002v-15.002h105z%22%2F%3E%3Cpath%20d%3D%22m960%20119.999h45v-104.999h15v15h15v14.999h15v75.001h15v15h-15v90h-15v15h-15v15h-15v-105h-45v105.002l-45-.002v-105h-30v-15h15v-15.001h15v-75h15v-14.997h15v-15.002h15z%22%2F%3E%3Cpath%20d%3D%22m1125%20119.999h45v-104.999h15v15h15v15h15v180h-15v15h-15v15.002l-75-.002v-15h-15v-15h-15v-45.001h15v-14.997-.002h30v60h45v-75h-90v-105.001h15v-14.997h15v-15.002h15z%22%2F%3E%3C%2Fg%3E%3C%2Fsvg%3E%0A") !important;
    mask-position: center !important;
    mask-repeat: no-repeat !important;
    mask-size: contain !important;
    transform: translate(-50%, -50%) !important;
    z-index: 3 !important;
  }
  body.activity-stream:has(#root:empty) #root::after {
    content: "" !important;
    position: absolute !important;
    left: 50% !important;
    top: var(--om-cue-top) !important;
    width: var(--om-space-hairline) !important;
    height: calc(var(--om-space-huge) + var(--om-space-xxs)) !important;
    background: var(--om-accent-soft) !important;
    border-radius: var(--om-radius-small) !important;
    z-index: 3 !important;
  }
  body.activity-stream:has(#root:empty)::before {
    content: "KEYBOARD-FIRST BROWSER" !important;
    position: absolute !important;
    left: 50% !important;
    top: calc(var(--om-cue-top) + var(--om-space-huge) + var(--om-space-xxxl)) !important;
    transform: translateX(-50%) !important;
    z-index: 3 !important;
    font-size: var(--om-font-caption) !important;
    font-weight: 600 !important;
    line-height: 1 !important;
    letter-spacing: 0.26em !important;
    text-indent: 0.26em !important;
    color: var(--om-fg-soft) !important;
    white-space: nowrap !important;
  }
  /* Keys column */
  body.activity-stream:has(#root:empty)::after {
    content: "CTRL L\A CTRL TAB" !important;
    position: absolute !important;
    left: calc(50% - var(--om-space-huge) * 6 - var(--om-space-xxs)) !important;
    top: var(--om-keys-top) !important;
    width: calc(var(--om-space-huge) * 3 + var(--om-space-xxl)) !important;
    white-space: pre !important;
    text-align: right !important;
    z-index: 3 !important;
    font-size: var(--om-font-body) !important;
    font-weight: 700 !important;
    line-height: 2.0 !important;
    letter-spacing: 0.08em !important;
    color: var(--om-accent) !important;
  }
  /* Action labels column */
  html::before {
    content: "SEARCH OR COMMAND\A RECENT TABS" !important;
    position: absolute !important;
    left: calc(50% - var(--om-space-huge) - var(--om-space-xl)) !important;
    top: var(--om-keys-top) !important;
    white-space: pre !important;
    text-align: left !important;
    z-index: 5 !important;
    font-size: var(--om-font-body) !important;
    font-weight: 500 !important;
    line-height: 2.0 !important;
    letter-spacing: 0.08em !important;
    color: var(--om-fg-soft) !important;
  }
  /* omarchy-remote:newtab:end */
}

/* ==========================================================================
   Browser-owned surfaces — Preferences, downloads, history, add-ons, PDF,
   reader mode, error pages, dialogs, print settings, and DevTools in builds
   that ship the DevTools UI.
   These are internal Gecko documents, not web pages: every rule is scoped to
   a Mozilla URI so ordinary sites never see Omarchy styles.
   ========================================================================== */

@-moz-document url-prefix("about:preferences"), url-prefix("about:downloads"), url-prefix("about:addons"), url-prefix("about:history"), url-prefix("about:firefoxview"), url-prefix("about:logins"), url-prefix("about:config"), url-prefix("about:profiles"), url-prefix("about:processes"), url-prefix("about:support"), url-prefix("about:debugging"), url-prefix("about:performance"), url-prefix("about:policies"), url-prefix("about:profiling"), url-prefix("chrome://browser/content/"), url-prefix("chrome://global/content/"), url-prefix("chrome://mozapps/content/") {
  /* Chrome-privileged about: pages (settings, add-ons, downloads, print
     preview, migration and dialogs) are loaded inside browser.xhtml in the
     parent process, where Gecko matches @-moz-document against the embedding
     browser.xhtml URL and ignores the page's own about:/chrome: URL. The
     rules below therefore cover the parent-process chrome URL space too, and
     exclude browser.xhtml itself with :root:not(#main-window). :root also
     matches XUL about:downloads, which has a <window> root instead of <html>. */

  :root:not(#main-window) {
    color-scheme: dark !important;
    --om-bg: {{ background }} !important;
    --om-bg-deep: {{ darker_background }} !important;
    --om-surface: {{ om_bar_bg }} !important;
    --om-fg: {{ foreground }} !important;
    --om-fg-bright: {{ bright_foreground }} !important;
    --om-fg-muted: {{ muted }} !important;
    --om-fg-soft: {{ om_fg_soft }} !important;
    --om-accent: {{ accent }} !important;
    --om-accent-soft: {{ om_accent_soft }} !important;
    --om-line: {{ om_control_normal_border }} !important;
    --om-line-soft: {{ om_line_soft }} !important;
    --om-selection: {{ om_selection_bg }} !important;
    --om-selection-fg: {{ om_control_selected_color }} !important;
    --om-radius: {{ om_radius }} !important;
    --om-radius-small: {{ om_radius_small }} !important;
    --om-font-ui: {{ om_font_family }} !important;
    --om-font-caption: {{ om_font_caption }} !important;
    --om-font-body-small: {{ om_font_body_small }} !important;
    --om-font-body: {{ om_font_body }} !important;
    --om-font-subtitle: {{ om_font_subtitle }} !important;
    --om-font-title: {{ om_font_title }} !important;
    --om-font-heading: {{ om_font_heading }} !important;
    --om-space-xxs: {{ om_space_xxs }} !important;
    --om-space-xs: {{ om_space_xs }} !important;
    --om-space-sm: {{ om_space_sm }} !important;
    --om-space-md: {{ om_space_md }} !important;
    --om-space-lg: {{ om_space_lg }} !important;
    --om-space-xl: {{ om_space_xl }} !important;
    --om-space-xxl: {{ om_space_xxl }} !important;
    --om-space-xxxl: {{ om_space_xxxl }} !important;
    --om-space-huge: {{ om_space_huge }} !important;
    --om-control-height: {{ om_control_height }} !important;
    --om-control-padding-x: {{ om_control_padding_x }} !important;
    --om-control-padding-y: {{ om_control_padding_y }} !important;
    --om-row-gap: {{ om_row_gap }} !important;
    --om-panel-padding: {{ om_panel_padding }} !important;
    --om-panel-gap: {{ om_panel_gap }} !important;
    --om-popup-padding: {{ om_popup_padding }} !important;
    --om-control-normal-bg: {{ om_control_normal_bg }} !important;
    --om-control-normal-border: {{ om_control_normal_border }} !important;
    --om-control-normal-border-width: {{ om_control_normal_border_width }} !important;
    --om-control-hover-bg: {{ om_control_hover_bg }} !important;
    --om-control-hover-border: {{ om_control_hover_border }} !important;
    --om-control-hover-border-width: {{ om_control_hover_border_width }} !important;
    --om-control-focus-bg: {{ om_control_focus_bg }} !important;
    --om-control-focus-border: {{ om_control_focus_border }} !important;
    --om-control-focus-border-width: {{ om_control_focus_border_width }} !important;
    --om-control-selected-bg: {{ om_control_selected_bg }} !important;
    --om-control-selected-border: {{ om_control_selected_border }} !important;
    --om-control-selected-border-width: {{ om_control_selected_border_width }} !important;
    --om-control-selected-color: {{ om_control_selected_color }} !important;
    --om-control-pressed-bg: {{ om_control_pressed_bg }} !important;
    --om-ease: 140ms cubic-bezier(0.23, 1, 0.32, 1) !important;

    /* Standard Firefox in-content tokens inherit through shadow DOM roots. */
    --in-content-page-background: var(--om-bg) !important;
    --in-content-page-color: var(--om-fg) !important;
    --in-content-deemphasized-text: var(--om-fg-muted) !important;
    --in-content-box-background: var(--om-control-normal-bg) !important;
    --in-content-box-background-odd: var(--om-surface) !important;
    --in-content-box-info-background: var(--om-muted-surface, var(--om-control-normal-bg)) !important;
    --in-content-box-border-color: var(--om-line) !important;
    --in-content-border-color: var(--om-line-soft) !important;
    --in-content-border-hover: var(--om-control-hover-border) !important;
    --in-content-item-hover: var(--om-control-hover-bg) !important;
    --in-content-item-hover-text: var(--om-fg-bright) !important;
    --in-content-item-selected: var(--om-control-selected-bg) !important;
    --in-content-item-selected-text: var(--om-control-selected-color) !important;
    --in-content-item-selected-border: var(--om-control-selected-border) !important;
    --in-content-primary-button-background: var(--om-control-selected-bg) !important;
    --in-content-primary-button-background-hover: var(--om-control-hover-bg) !important;
    --in-content-primary-button-background-active: var(--om-control-pressed-bg) !important;
    --in-content-primary-button-text-color: var(--om-fg-bright) !important;
    --in-content-button-background: var(--om-control-normal-bg) !important;
    --in-content-button-background-hover: var(--om-control-hover-bg) !important;
    --in-content-button-background-active: var(--om-control-pressed-bg) !important;
    --in-content-button-text-color: var(--om-fg) !important;
    --in-content-button-text-color-hover: var(--om-fg-bright) !important;
    --in-content-button-border-color: var(--om-line) !important;
    --in-content-link-color: var(--om-accent) !important;
    --in-content-link-color-hover: var(--om-fg-bright) !important;
    --in-content-link-color-active: var(--om-accent) !important;
    --in-content-focus-outline-color: var(--om-accent) !important;
    --in-content-focus-outline: 2px solid var(--om-accent) !important;
    --in-content-table-background: var(--om-bg) !important;
    --in-content-table-border-color: var(--om-line-soft) !important;

    --background-color-canvas: var(--om-bg) !important;
    --background-color-box: var(--om-control-normal-bg) !important;
    --background-color-box-info: var(--om-surface) !important;
    --background-color-list-item-hover: var(--om-control-hover-bg) !important;
    --background-color-warning: var(--om-control-normal-bg) !important;
    --background-color-overlay: var(--om-bg) !important;
    --background-color-critical: var(--om-control-normal-bg) !important;
    --card-background-color: var(--om-control-normal-bg) !important;
    --card-border: 1px solid var(--om-line-soft) !important;
    --card-border-radius: var(--om-radius) !important;
    --card-box-shadow: none !important;
    --card-box-shadow-hover: none !important;
    --dialog-background-color: var(--om-bg-lift, var(--om-surface)) !important;
    --dialog-border-color: var(--om-line) !important;
    --dialog-border-radius: var(--om-radius) !important;
    --panel-background-color: var(--om-surface) !important;
    --panel-border-color: var(--om-line) !important;
    --panel-border-radius: var(--om-radius) !important;
    --panel-text-color: var(--om-fg) !important;
    --text-color: var(--om-fg) !important;
    --text-color-deemphasized: var(--om-fg-muted) !important;
    --text-color-error: var(--om-accent) !important;
    --border-color: var(--om-line-soft) !important;
    --border-color-deemphasized: var(--om-line-soft) !important;
    --border-color-interactive: var(--om-line) !important;
    --border-color-interactive-hover: var(--om-control-hover-border) !important;
    --border-color-interactive-active: var(--om-accent) !important;
    --color-accent-primary: var(--om-accent) !important;
    --color-accent-primary-hover: var(--om-fg-bright) !important;
    --color-accent-primary-active: var(--om-accent) !important;
    --color-accent-primary-selected: var(--om-accent) !important;
    --link-color: var(--om-accent) !important;
    --link-color-hover: var(--om-fg-bright) !important;
    --link-color-active: var(--om-accent) !important;
    --focus-outline-color: var(--om-accent) !important;
    --focus-outline: 2px solid var(--om-accent) !important;
    --button-background-color: var(--om-control-normal-bg) !important;
    --button-background-color-hover: var(--om-control-hover-bg) !important;
    --button-background-color-active: var(--om-control-pressed-bg) !important;
    --button-background-color-primary: var(--om-control-selected-bg) !important;
    --button-background-color-primary-hover: var(--om-control-hover-bg) !important;
    --button-background-color-primary-active: var(--om-control-pressed-bg) !important;
    --button-text-color: var(--om-fg) !important;
    --button-text-color-hover: var(--om-fg-bright) !important;
    --button-text-color-active: var(--om-fg-bright) !important;
    --button-text-color-primary: var(--om-fg-bright) !important;
    --button-text-color-primary-hover: var(--om-fg-bright) !important;
    --button-border-color: var(--om-line) !important;
    --button-border-color-hover: var(--om-control-hover-border) !important;
    --button-border-color-active: var(--om-accent) !important;
    --button-border-color-primary: var(--om-control-selected-border) !important;
    --button-border-radius: var(--om-radius) !important;
    --input-border-color: var(--om-line) !important;
    --input-bg-color: var(--om-control-normal-bg) !important;
    --field-bg-color: var(--om-control-normal-bg) !important;
    --field-border-color: var(--om-line) !important;
    --selected-background: var(--om-control-selected-bg) !important;
    --selected-foreground: var(--om-control-selected-color) !important;
  
    --icon-color: var(--om-fg) !important;
    --icon-color-deemphasized: var(--om-fg-muted) !important;
    --icon-color-critical: var(--om-accent) !important;
    --icon-color-warning: var(--om-accent) !important;
    --icon-color-information: var(--om-accent) !important;
    --icon-color-success: var(--om-accent) !important;
    --background-color-information: var(--om-control-normal-bg) !important;
    --background-color-success: var(--om-control-normal-bg) !important;
    --border-color-error: var(--om-accent) !important;
    --border-color-warning: var(--om-accent) !important;
    --border-color-success: var(--om-line) !important;
    --border-color-information: var(--om-line) !important;
    --input-background-color: var(--om-control-normal-bg) !important;
    --input-background-color-hover: var(--om-control-hover-bg) !important;
    --input-border-color: var(--om-line) !important;
    --border-radius-small: var(--om-radius-small) !important;
    --border-radius-medium: var(--om-radius) !important;
    --border-radius-large: var(--om-radius) !important;
    --table-row-background-color: var(--om-bg) !important;
    --table-header-background-color: var(--om-control-selected-bg) !important;
    --toolbar-background-color: var(--om-surface) !important;
    --toolbar-color: var(--om-fg) !important;
    --sidebar-background-color: var(--om-surface) !important;
    --sidebar-color: var(--om-fg) !important;
    --sidebar-border-color: var(--om-line-soft) !important;
    --popup-background-color: var(--om-surface) !important;
    --menu-background-color: var(--om-surface) !important;
    --menu-color: var(--om-fg) !important;
    --menuitem-hover-background-color: var(--om-control-hover-bg) !important;
    --menuitem-hover-color: var(--om-fg-bright) !important;
    --panel-shadow: none !important;
    --card-shadow: none !important;
  }

  :root:not(#main-window),
  :root:not(#main-window) body {
    background-color: var(--om-bg) !important;
    color: var(--om-fg) !important;
    font-family: var(--om-font-ui) !important;
    color-scheme: dark !important;
  }
  :root:not(#main-window), :root:not(#main-window) * { scrollbar-color: var(--om-accent-soft) transparent !important; scrollbar-width: thin !important; }
  :root:not(#main-window)::selection, :root:not(#main-window) ::selection { background-color: var(--om-selection) !important; color: var(--om-selection-fg) !important; }
  :root:not(#main-window) a,
  :root:not(#main-window) .text-link,
  :root:not(#main-window) .learnMore,
  :root:not(#main-window) .link { color: var(--om-accent) !important; }
  :root:not(#main-window) a:hover,
  :root:not(#main-window) .text-link:hover { color: var(--om-fg-bright) !important; }
  :root:not(#main-window) h1,
  :root:not(#main-window) h2,
  :root:not(#main-window) h3,
  :root:not(#main-window) h4,
  :root:not(#main-window) .title { color: var(--om-fg-bright) !important; font-family: var(--om-font-ui) !important; }
  :root:not(#main-window) h1 { font-size: var(--om-font-heading) !important; }
  :root:not(#main-window) h2 { font-size: var(--om-font-title) !important; }
  :root:not(#main-window) p,
  :root:not(#main-window) label,
  :root:not(#main-window) description,
  :root:not(#main-window) .description-deemphasized { color: var(--om-fg) !important; }

  :root:not(#main-window) button,
  :root:not(#main-window) .button,
  :root:not(#main-window) select,
  :root:not(#main-window) input,
  :root:not(#main-window) textarea,
  :root:not(#main-window) search-textbox,
  :root:not(#main-window) menulist,
  :root:not(#main-window) moz-button,
  :root:not(#main-window) moz-toggle,
  :root:not(#main-window) moz-checkbox,
  :root:not(#main-window) moz-radio,
  :root:not(#main-window) moz-select {
    font-family: var(--om-font-ui) !important;
    border-radius: var(--om-radius) !important;
  }
  :root:not(#main-window) button,
  :root:not(#main-window) .button,
  :root:not(#main-window) select,
  :root:not(#main-window) input[type="text"],
  :root:not(#main-window) input[type="search"],
  :root:not(#main-window) input[type="url"],
  :root:not(#main-window) input[type="email"],
  :root:not(#main-window) input[type="password"],
  :root:not(#main-window) input[type="number"],
  :root:not(#main-window) textarea,
  :root:not(#main-window) search-textbox {
    min-height: var(--om-control-height) !important;
    padding: var(--om-control-padding-y) var(--om-control-padding-x) !important;
    border-width: var(--om-control-normal-border-width) !important;
    border-style: solid !important;
    border-color: var(--om-line) !important;
    background-color: var(--om-control-normal-bg) !important;
    color: var(--om-fg) !important;
    box-shadow: none !important;
    transition: background-color var(--om-ease), border-color var(--om-ease), color var(--om-ease) !important;
  }
  :root:not(#main-window) button:hover,
  :root:not(#main-window) .button:hover,
  :root:not(#main-window) select:hover,
  :root:not(#main-window) input:hover,
  :root:not(#main-window) textarea:hover,
  :root:not(#main-window) search-textbox:hover {
    background-color: var(--om-control-hover-bg) !important;
    border-color: var(--om-control-hover-border) !important;
    color: var(--om-fg-bright) !important;
  }
  :root:not(#main-window) button:focus-visible,
  :root:not(#main-window) .button:focus-visible,
  :root:not(#main-window) select:focus-visible,
  :root:not(#main-window) input:focus-visible,
  :root:not(#main-window) textarea:focus-visible,
  :root:not(#main-window) a:focus-visible,
  :root:not(#main-window) [tabindex]:focus-visible {
    outline: 2px solid var(--om-accent) !important;
    outline-offset: 2px !important;
  }
  :root:not(#main-window) button.primary,
  :root:not(#main-window) .button.primary,
  :root:not(#main-window) button[primary],
  :root:not(#main-window) .primary {
    background-color: var(--om-control-selected-bg) !important;
    border-color: var(--om-control-selected-border) !important;
    color: var(--om-fg-bright) !important;
  }
  :root:not(#main-window) button.primary:hover,
  :root:not(#main-window) .button.primary:hover,
  :root:not(#main-window) button[primary]:hover {
    background-color: var(--om-control-hover-bg) !important;
    border-color: var(--om-accent) !important;
  }
  :root:not(#main-window) input::placeholder,
  :root:not(#main-window) textarea::placeholder { color: var(--om-fg-muted) !important; opacity: 1 !important; }
  :root:not(#main-window) hr,
  :root:not(#main-window) .separator,
  :root:not(#main-window) moz-separator { border-color: var(--om-line-soft) !important; }

  /* Preferences, history, downloads and password managers share this shell. */
  :root:not(#main-window) #categories,
  :root:not(#main-window) .sidebar,
  :root:not(#main-window) .navigation,
  :root:not(#main-window) .pane-sidebar,
  :root:not(#main-window) .category-header {
    background-color: var(--om-surface) !important;
    color: var(--om-fg) !important;
    border-color: var(--om-line-soft) !important;
  }
  :root:not(#main-window) .category,
  :root:not(#main-window) .sidebar-item,
  :root:not(#main-window) .navigation-item,
  :root:not(#main-window) richlistitem,
  :root:not(#main-window) .list-item {
    border-radius: var(--om-radius) !important;
    color: var(--om-fg) !important;
    transition: background-color var(--om-ease), color var(--om-ease) !important;
  }
  :root:not(#main-window) .category:hover,
  :root:not(#main-window) .sidebar-item:hover,
  :root:not(#main-window) richlistitem:hover,
  :root:not(#main-window) .list-item:hover {
    background-color: var(--om-control-hover-bg) !important;
    color: var(--om-fg-bright) !important;
  }
  :root:not(#main-window) .category[selected],
  :root:not(#main-window) .category.selected,
  :root:not(#main-window) .sidebar-item[selected],
  :root:not(#main-window) richlistbox:focus richlistitem[selected] {
    background-color: var(--om-control-selected-bg) !important;
    color: var(--om-control-selected-color) !important;
    box-shadow: inset 2px 0 0 var(--om-control-selected-border) !important;
  }
  :root:not(#main-window) groupbox,
  :root:not(#main-window) .card,
  :root:not(#main-window) .setting-group,
  :root:not(#main-window) .subcategory,
  :root:not(#main-window) .main-content,
  :root:not(#main-window) .pane-container,
  :root:not(#main-window) .preferences-body {
    background-color: var(--om-bg) !important;
    color: var(--om-fg) !important;
    border-color: var(--om-line-soft) !important;
    border-radius: var(--om-radius) !important;
    box-shadow: none !important;
  }
  :root:not(#main-window) #categories,
  :root:not(#main-window) #downloadsListBox,
  :root:not(#main-window) #historyList,
  :root:not(#main-window) #addonsList,
  :root:not(#main-window) #login-list,
  :root:not(#main-window) #searchInput,
  :root:not(#main-window) .search-container {
    border-color: var(--om-line-soft) !important;
  }
  :root:not(#main-window) richlistbox,
  :root:not(#main-window) #downloadsListBox,
  :root:not(#main-window) tree,
  :root:not(#main-window) .list,
  :root:not(#main-window) table {
    background-color: var(--om-bg) !important;
    color: var(--om-fg) !important;
    border-color: var(--om-line-soft) !important;
  }
  :root:not(#main-window) richlistitem,
  :root:not(#main-window) .download,
  :root:not(#main-window) .addon,
  :root:not(#main-window) .login-list-item { border-color: var(--om-line-soft) !important; }
  :root:not(#main-window) .downloadButton,
  :root:not(#main-window) .downloadMainArea,
  :root:not(#main-window) .downloadDetails,
  :root:not(#main-window) .downloadTarget { color: var(--om-fg) !important; }
  :root:not(#main-window) .downloadDetails,
  :root:not(#main-window) .description-deemphasized { color: var(--om-fg-muted) !important; }
  :root:not(#main-window) progress,
  :root:not(#main-window) progressmeter,
  :root:not(#main-window) moz-progress {
    accent-color: var(--om-accent) !important;
    color: var(--om-accent) !important;
    background-color: var(--om-control-normal-bg) !important;
    border-radius: var(--om-radius-small) !important;
  }
  /* Add-ons and themes (shadow DOM components inherit these tokens). */
  :root:not(#main-window) addon-card,
  :root:not(#main-window) recommended-addon-card,
  :root:not(#main-window) .addon-card,
  :root:not(#main-window) .theme-card {
    --card-background-color: var(--om-control-normal-bg) !important;
    --card-border: 1px solid var(--om-line-soft) !important;
    --card-border-radius: var(--om-radius) !important;
    background-color: var(--om-control-normal-bg) !important;
    color: var(--om-fg) !important;
    border: 1px solid var(--om-line-soft) !important;
    border-radius: var(--om-radius) !important;
    box-shadow: none !important;
  }
  :root:not(#main-window) addon-card:hover,
  :root:not(#main-window) .addon-card:hover { border-color: var(--om-control-hover-border) !important; }
  :root:not(#main-window) .addon-name,
  :root:not(#main-window) .addon-name-link { color: var(--om-fg-bright) !important; }
  :root:not(#main-window) .addon-description,
  :root:not(#main-window) .addon-author,
  :root:not(#main-window) .addon-meta { color: var(--om-fg-muted) !important; }
  :root:not(#main-window) panel-list,
  :root:not(#main-window) .dropdown-menu { --panel-background: var(--om-surface) !important; --panel-color: var(--om-fg) !important; --panel-border: 1px solid var(--om-line) !important; }
  :root:not(#main-window) #theme-customization,
  :root:not(#main-window) .theme-customization { background-color: var(--om-bg) !important; }

  /* Print settings panel. The page preview keeps its own paper colour. */
  :root:not(#main-window) .previewStack,
  :root:not(#main-window) .printSettingsBrowser,
  :root:not(#main-window) .header-container,
  :root:not(#main-window) .body-container {
    background-color: var(--om-bg) !important;
    color: var(--om-fg) !important;
  }
  :root:not(#main-window) .print-settings,
  :root:not(#main-window) #print,
  :root:not(#main-window) #print-settings,
  :root:not(#main-window) .section-block { background-color: var(--om-bg) !important; color: var(--om-fg) !important; }
  :root:not(#main-window) .header-container { border-bottom: 1px solid var(--om-line-soft) !important; }
  :root:not(#main-window) select,
  :root:not(#main-window) option { background-color: var(--om-control-normal-bg) !important; color: var(--om-fg) !important; }
  :root:not(#main-window) dialog,
  :root:not(#main-window) .dialog,
  :root:not(#main-window) .dialogBox,
  :root:not(#main-window) .dialogOverlay,
  :root:not(#main-window) .commonDialog,
  :root:not(#main-window) #commonDialog {
    background-color: var(--om-bg) !important;
    color: var(--om-fg) !important;
    border: 1px solid var(--om-line) !important;
    border-radius: var(--om-radius) !important;
    box-shadow: none !important;
  }
}

/* --------------------------------------------------------------------------
   Reader mode
   -------------------------------------------------------------------------- */
@-moz-document url-prefix("about:reader") {
  /* omarchy-remote:reader:start */
  :root {
    color-scheme: dark !important;
    --om-bg: {{ background }} !important;
    --om-surface: {{ om_bar_bg }} !important;
    --om-fg: {{ foreground }} !important;
    --om-fg-bright: {{ bright_foreground }} !important;
    --om-fg-muted: {{ muted }} !important;
    --om-accent: {{ accent }} !important;
    --om-accent-soft: {{ om_accent_soft }} !important;
    --om-line: {{ om_control_normal_border }} !important;
    --om-line-soft: {{ om_line_soft }} !important;
    --om-selection: {{ om_selection_bg }} !important;
    --om-selection-fg: {{ om_control_selected_color }} !important;
    --om-radius: {{ om_radius }} !important;
    --om-radius-small: {{ om_radius_small }} !important;
    --om-font-ui: {{ om_font_family }} !important;
    --om-font-caption: {{ om_font_caption }} !important;
    --om-font-body: {{ om_font_body }} !important;
    --om-control-normal-bg: {{ om_control_normal_bg }} !important;
    --om-control-hover-bg: {{ om_control_hover_bg }} !important;
    --om-control-hover-border: {{ om_control_hover_border }} !important;
    --om-control-selected-bg: {{ om_control_selected_bg }} !important;
    --om-control-selected-border: {{ om_control_selected_border }} !important;
    --om-control-selected-color: {{ om_control_selected_color }} !important;
    --main-background: var(--om-bg) !important;
    --dark-theme-background: var(--om-bg) !important;
    --light-theme-background: var(--om-bg) !important;
    --gray-theme-background: var(--om-bg) !important;
    --custom-theme-background: var(--om-bg) !important;
    --primary-color: var(--om-fg) !important;
    --link-color: var(--om-accent) !important;
    --link-color-hover: var(--om-fg-bright) !important;
    --link-color-active: var(--om-accent) !important;
    --link-foreground: var(--om-accent) !important;
    --visited-link-foreground: var(--om-fg-muted) !important;
    --selected-background: var(--om-control-selected-bg) !important;
    --text-selected-background: var(--om-selection) !important;
    --text-selected-foreground: var(--om-selection-fg) !important;
    --toolbar-border: var(--om-line-soft) !important;
    --toolbar-button-background: transparent !important;
    --toolbar-button-background-hover: var(--om-control-hover-bg) !important;
    --toolbar-button-background-active: var(--om-control-selected-bg) !important;
    --toolbar-button-border: transparent !important;
    --toolbar-button-border-hover: var(--om-control-hover-border) !important;
    --toolbar-button-border-active: var(--om-control-selected-border) !important;
    --toolbar-button-foreground: var(--om-fg) !important;
    --toolbar-button-foreground-hover: var(--om-fg-bright) !important;
    --toolbar-button-foreground-active: var(--om-control-selected-color) !important;
    --popup-background: var(--om-surface) !important;
    --popup-border: var(--om-line) !important;
    --popup-button-background: transparent !important;
    --popup-button-background-hover: var(--om-control-hover-bg) !important;
    --popup-button-background-active: var(--om-control-selected-bg) !important;
    --popup-button-border: transparent !important;
    --popup-button-foreground: var(--om-fg) !important;
    --popup-button-foreground-hover: var(--om-fg-bright) !important;
    --tooltip-background: var(--om-surface) !important;
    --tooltip-border: var(--om-line) !important;
    --outline-focus-color: var(--om-accent) !important;
    --focus-outline-offset: 2px !important;
    --border-radius-small: var(--om-radius-small) !important;
  }
  html, body, .container, #moz-reader-content, .toolbar, .reader-toolbar {
    background-color: var(--om-bg) !important;
    color: var(--om-fg) !important;
    font-family: var(--om-font-ui) !important;
  }
  .toolbar {
    background-color: var(--om-surface) !important;
    border-bottom: 1px solid var(--om-line-soft) !important;
    border-radius: 0 !important;
  }
  #moz-reader-content :is(h1, h2, h3, h4, h5, h6, p, li, blockquote, pre, code) {
    color: var(--om-fg) !important;
    font-family: var(--om-font-ui) !important;
  }
  #moz-reader-content a { color: var(--om-accent) !important; }
  #reader-domain, #reader-site-name, .reader-domain { color: var(--om-fg-muted) !important; }
  #reader-title, .reader-title { color: var(--om-fg-bright) !important; }
  .toolbar button, .reader-toolbar button, .dropdown, .dropdown-popup, .popup {
    background-color: var(--om-control-normal-bg) !important;
    color: var(--om-fg) !important;
    border-color: var(--om-line) !important;
    border-radius: var(--om-radius) !important;
    box-shadow: none !important;
  }
  ::selection { background-color: var(--om-selection) !important; color: var(--om-selection-fg) !important; }
  * { scrollbar-color: var(--om-accent-soft) transparent !important; scrollbar-width: thin !important; }
  /* omarchy-remote:reader:end */
}

/* --------------------------------------------------------------------------
   Error pages: offline, certificate and blocked-site screens
   -------------------------------------------------------------------------- */
@-moz-document url-prefix("about:neterror"), url-prefix("about:certerror"), url-prefix("about:blocked"), url-prefix("about:tabcrashed"), url-prefix("about:restartrequired"), url-prefix("about:sessionrestore") {
  /* omarchy-remote:error:start */
  :root {
    color-scheme: dark !important;
    --om-bg: {{ background }} !important;
    --om-surface: {{ om_bar_bg }} !important;
    --om-fg: {{ foreground }} !important;
    --om-fg-bright: {{ bright_foreground }} !important;
    --om-fg-muted: {{ muted }} !important;
    --om-accent: {{ accent }} !important;
    --om-line: {{ om_control_normal_border }} !important;
    --om-line-soft: {{ om_line_soft }} !important;
    --om-radius: {{ om_radius }} !important;
    --om-font-ui: {{ om_font_family }} !important;
    --om-font-body: {{ om_font_body }} !important;
    --om-font-heading: {{ om_font_heading }} !important;
    --om-control-normal-bg: {{ om_control_normal_bg }} !important;
    --om-control-hover-bg: {{ om_control_hover_bg }} !important;
    --om-control-hover-border: {{ om_control_hover_border }} !important;
    --om-control-selected-bg: {{ om_control_selected_bg }} !important;
    --om-control-selected-border: {{ om_control_selected_border }} !important;
    --om-control-selected-color: {{ om_control_selected_color }} !important;
    --background-color-canvas: var(--om-bg) !important;
    --background-color-box: var(--om-control-normal-bg) !important;
    --background-color-box-info: var(--om-surface) !important;
    --background-color-warning: var(--om-control-normal-bg) !important;
    --border-color: var(--om-line-soft) !important;
    --border-radius-small: var(--om-radius) !important;
    --text-color: var(--om-fg) !important;
    --icon-color-warning: var(--om-accent) !important;
  }
  html, body, #errorPageContainer, .error-page, .certerror, .blocked, .tabcrashed {
    background-color: var(--om-bg) !important;
    color: var(--om-fg) !important;
    font-family: var(--om-font-ui) !important;
  }
  h1, .title, #errorTitle { color: var(--om-fg-bright) !important; font-family: var(--om-font-ui) !important; }
  .short-description, .long-description, p, li, #errorShortDesc, #errorLongDesc { color: var(--om-fg) !important; }
  a { color: var(--om-accent) !important; }
  button, .button, #netErrorButtonContainer button, .primary {
    min-height: var(--om-control-height, 28px) !important;
    padding: 6px 12px !important;
    border: 1px solid var(--om-line) !important;
    border-radius: var(--om-radius) !important;
    background-color: var(--om-control-normal-bg) !important;
    color: var(--om-fg) !important;
    box-shadow: none !important;
  }
  button:hover, .button:hover {
    background-color: var(--om-control-hover-bg) !important;
    border-color: var(--om-control-hover-border) !important;
    color: var(--om-fg-bright) !important;
  }
  button.primary, #netErrorButtonContainer button.primary {
    background-color: var(--om-control-selected-bg) !important;
    border-color: var(--om-control-selected-border) !important;
    color: var(--om-fg-bright) !important;
  }
  code, pre, .error-code { background-color: var(--om-surface) !important; color: var(--om-fg-muted) !important; border-radius: var(--om-radius) !important; }
  /* omarchy-remote:error:end */
}

/* --------------------------------------------------------------------------
   PDF viewer — toolbar, sidebar and dialogs follow Omarchy; document pages
   keep their original paper colour so ink is never inverted.
   -------------------------------------------------------------------------- */
@-moz-document url-prefix("resource://pdf.js/"), url-prefix("chrome://pdfjs/") {
  /* omarchy-remote:pdf:start */
  :root {
    color-scheme: dark !important;
    --om-bg: {{ background }} !important;
    --om-bg-deep: {{ darker_background }} !important;
    --om-surface: {{ om_bar_bg }} !important;
    --om-fg: {{ foreground }} !important;
    --om-fg-bright: {{ bright_foreground }} !important;
    --om-fg-muted: {{ muted }} !important;
    --om-accent: {{ accent }} !important;
    --om-accent-soft: {{ om_accent_soft }} !important;
    --om-line: {{ om_control_normal_border }} !important;
    --om-line-soft: {{ om_line_soft }} !important;
    --om-radius: {{ om_radius }} !important;
    --om-radius-small: {{ om_radius_small }} !important;
    --om-font-ui: {{ om_font_family }} !important;
    --om-control-normal-bg: {{ om_control_normal_bg }} !important;
    --om-control-hover-bg: {{ om_control_hover_bg }} !important;
    --om-control-hover-border: {{ om_control_hover_border }} !important;
    --om-control-selected-bg: {{ om_control_selected_bg }} !important;
    --om-control-selected-border: {{ om_control_selected_border }} !important;
    --om-control-selected-color: {{ om_control_selected_color }} !important;
    --body-bg-color: var(--om-bg-deep) !important;
    --toolbar-bg-color: var(--om-surface) !important;
    --toolbar-border-color: var(--om-line-soft) !important;
    --sidebar-bg-color: var(--om-surface) !important;
    --sidebar-background-color: var(--om-surface) !important;
    --sidebar-border-color: var(--om-line-soft) !important;
    --main-color: var(--om-fg) !important;
    --button-bg: var(--om-control-normal-bg) !important;
    --button-hover-bg: var(--om-control-hover-bg) !important;
    --button-active-bg: var(--om-control-selected-bg) !important;
    --field-bg-color: var(--om-control-normal-bg) !important;
    --field-border-color: var(--om-line) !important;
    --dropdown-bg-color: var(--om-surface) !important;
    --doorhanger-bg-color: var(--om-surface) !important;
    --doorhanger-border-color: var(--om-line) !important;
    --dialog-bg-color: var(--om-bg) !important;
    --dialog-border-color: var(--om-line) !important;
    --separator-color: var(--om-line-soft) !important;
    --progressBar-color: var(--om-accent) !important;
    --progressBar-bg-color: var(--om-control-normal-bg) !important;
    --toggled-btn-bg-color: var(--om-control-selected-bg) !important;
    --toggled-btn-color: var(--om-fg-bright) !important;
    --selected-bg-color: var(--om-control-selected-bg) !important;
    --selected-color: var(--om-fg-bright) !important;
    --treeitem-color: var(--om-fg) !important;
    --treeitem-hover-color: var(--om-control-hover-bg) !important;
    --treeitem-selected-color: var(--om-control-selected-bg) !important;
    --link-color: var(--om-accent) !important;
    --focus-outline-color: var(--om-accent) !important;
    --background-color-canvas: var(--om-bg-deep) !important;
    --background-color-box: var(--om-control-normal-bg) !important;
    --border-color: var(--om-line-soft) !important;
    --text-color: var(--om-fg) !important;
    --button-background-color: var(--om-control-normal-bg) !important;
    --button-background-color-hover: var(--om-control-hover-bg) !important;
    --button-text-color: var(--om-fg) !important;
    --button-border-color: var(--om-line) !important;
  }
  html, body, #outerContainer, #mainContainer, #viewerContainer, #sidebarContainer,
  #toolbarContainer, #toolbarViewer, .toolbar, #secondaryToolbar, .doorHanger, .dialog {
    font-family: var(--om-font-ui) !important;
    color: var(--om-fg) !important;
    border-color: var(--om-line-soft) !important;
  }
  body, #outerContainer, #mainContainer, #viewerContainer, #viewer { background-color: var(--om-bg-deep) !important; }
  #toolbarContainer, #toolbarViewer, .toolbar, #secondaryToolbar, .doorHanger, .dialog, #sidebarContainer, #sidebarContent {
    background-color: var(--om-surface) !important;
    box-shadow: none !important;
  }
  #toolbarContainer, #sidebarContainer { border-color: var(--om-line-soft) !important; }
  .toolbarButton, .dropdownToolbarButton, .secondaryToolbarButton, button, select, input {
    color: var(--om-fg) !important;
    border-radius: var(--om-radius-small) !important;
    font-family: var(--om-font-ui) !important;
  }
  .toolbarButton:hover, .dropdownToolbarButton:hover, .secondaryToolbarButton:hover, button:hover {
    background-color: var(--om-control-hover-bg) !important;
    color: var(--om-fg-bright) !important;
  }
  .toolbarButton.toggled, .secondaryToolbarButton.toggled {
    background-color: var(--om-control-selected-bg) !important;
    color: var(--om-control-selected-color) !important;
  }
  #pageNumber, #scaleSelectContainer select, .dropdownToolbarButton, #findInput, #filenameInput {
    background-color: var(--om-control-normal-bg) !important;
    border: 1px solid var(--om-line) !important;
    color: var(--om-fg) !important;
  }
  #sidebarContent .treeItem, .treeItem {
    color: var(--om-fg) !important;
    border-radius: var(--om-radius-small) !important;
  }
  #sidebarContent .treeItem:hover, .treeItem:hover { background-color: var(--om-control-hover-bg) !important; }
  #sidebarContent .treeItem.selected, .treeItem.selected {
    background-color: var(--om-control-selected-bg) !important;
    color: var(--om-control-selected-color) !important;
  }
  .page { background-color: white !important; }
  #errorWrapper, #errorMessage { color: var(--om-fg) !important; font-family: var(--om-font-ui) !important; }
  /* omarchy-remote:pdf:end */
}

/* --------------------------------------------------------------------------
   DevTools — for builds that include the separate DevTools UI; all tools
   share the Omarchy palette through DevTools tokens
   -------------------------------------------------------------------------- */
@-moz-document url-prefix("chrome://devtools/"), url-prefix("resource://devtools/"), url-prefix("about:debugging") {
  :root {
    color-scheme: dark !important;
    --om-bg: {{ background }} !important;
    --om-bg-deep: {{ darker_background }} !important;
    --om-surface: {{ om_bar_bg }} !important;
    --om-fg: {{ foreground }} !important;
    --om-fg-bright: {{ bright_foreground }} !important;
    --om-fg-muted: {{ muted }} !important;
    --om-accent: {{ accent }} !important;
    --om-accent-soft: {{ om_accent_soft }} !important;
    --om-line: {{ om_control_normal_border }} !important;
    --om-line-soft: {{ om_line_soft }} !important;
    --om-selection: {{ om_selection_bg }} !important;
    --om-selection-fg: {{ om_control_selected_color }} !important;
    --om-radius: {{ om_radius }} !important;
    --om-radius-small: {{ om_radius_small }} !important;
    --om-font-ui: {{ om_font_family }} !important;
    --om-control-normal-bg: {{ om_control_normal_bg }} !important;
    --om-control-hover-bg: {{ om_control_hover_bg }} !important;
    --om-control-hover-border: {{ om_control_hover_border }} !important;
    --om-control-selected-bg: {{ om_control_selected_bg }} !important;
    --om-control-selected-border: {{ om_control_selected_border }} !important;
    --om-control-selected-color: {{ om_control_selected_color }} !important;
    --theme-body-background: var(--om-bg) !important;
    --theme-body-background-gradient: var(--om-bg) !important;
    --theme-body-color: var(--om-fg) !important;
    --theme-sidebar-background: var(--om-surface) !important;
    --theme-sidebar-color: var(--om-fg) !important;
    --theme-tab-toolbar-background: var(--om-surface) !important;
    --theme-tab-toolbar-color: var(--om-fg) !important;
    --theme-toolbar-background: var(--om-surface) !important;
    --theme-toolbar-color: var(--om-fg) !important;
    --theme-toolbar-hover: var(--om-control-hover-bg) !important;
    --theme-toolbar-hover-active: var(--om-control-selected-bg) !important;
    --theme-toolbar-selected-color: var(--om-accent) !important;
    --theme-selection-background: var(--om-control-selected-bg) !important;
    --theme-selection-color: var(--om-selection-fg) !important;
    --theme-border-color: var(--om-line-soft) !important;
    --theme-splitter-color: var(--om-line-soft) !important;
    --theme-focus-outline-color: var(--om-accent) !important;
    --theme-button-background: var(--om-control-normal-bg) !important;
    --theme-button-color: var(--om-fg) !important;
    --theme-button-hover: var(--om-control-hover-bg) !important;
    --theme-button-active: var(--om-control-selected-bg) !important;
    --theme-highlight-blue: var(--om-accent) !important;
    --theme-highlight-bluegrey: var(--om-fg-muted) !important;
    --theme-highlight-green: {{ green }} !important;
    --theme-highlight-lightorange: {{ yellow }} !important;
    --theme-highlight-orange: {{ yellow }} !important;
    --theme-highlight-red: {{ red }} !important;
    --theme-highlight-purple: {{ magenta }} !important;
    --theme-highlight-pink: {{ magenta }} !important;
    --theme-highlight-gray: var(--om-fg-muted) !important;
    --theme-comment: var(--om-fg-muted) !important;
    --theme-string: {{ green }} !important;
    --theme-keyword: {{ accent }} !important;
    --theme-property: {{ cyan }} !important;
    --theme-number: {{ yellow }} !important;
    --theme-console-input-bg-color: var(--om-control-normal-bg) !important;
    --theme-tooltip-background: var(--om-surface) !important;
    --theme-tooltip-color: var(--om-fg) !important;
    --theme-tooltip-border: var(--om-line) !important;
  }
  html, body, #toolbox-container, .theme-body, .theme-sidebar, .theme-toolbar {
    background-color: var(--om-bg) !important;
    color: var(--om-fg) !important;
    font-family: var(--om-font-ui) !important;
  }
  .theme-toolbar, .devtools-tabbar, #toolbox-tabs, .toolbox-tabs-wrapper {
    background-color: var(--om-surface) !important;
    color: var(--om-fg) !important;
    border-color: var(--om-line-soft) !important;
  }
  .devtools-tab, .toolbox-tab { border-radius: var(--om-radius-small) !important; color: var(--om-fg) !important; }
  .devtools-tab:hover, .toolbox-tab:hover { background-color: var(--om-control-hover-bg) !important; }
  .devtools-tab.selected, .toolbox-tab.selected {
    background-color: var(--om-control-selected-bg) !important;
    color: var(--om-control-selected-color) !important;
    border-color: var(--om-control-selected-border) !important;
  }
  ::selection { background-color: var(--om-selection) !important; color: var(--om-selection-fg) !important; }
  * { scrollbar-color: var(--om-accent-soft) transparent !important; scrollbar-width: thin !important; }
}
