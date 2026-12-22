/* Zen Omarchy · new tab canvas — ink, monogram mark, keyboard cues */

@-moz-document url("about:newtab"), url("about:home") {
  html,
  body {
    background: {{ background }} !important;
    color: {{ foreground }} !important;
    font-family: monospace !important;
    font-variant-ligatures: none !important;
  }

  html {
    position: relative !important;
    height: 100% !important;
    color-scheme: dark !important;
  }

  body.activity-stream:has(#root:empty) {
    position: relative !important;
    margin: 0 !important;
    min-height: 100vh !important;
    overflow: hidden !important;
  }

  /* Geometric mark: a hollow ink square with an accent core, then a stem. */
  body.activity-stream:has(#root:empty) #root::before {
    content: "" !important;
    position: absolute !important;
    left: 50% !important;
    top: 40% !important;
    width: 56px !important;
    height: 56px !important;
    box-sizing: border-box !important;
    border: 1px solid color-mix(in srgb, {{ accent }} 55%, transparent) !important;
    background: linear-gradient({{ accent }}, {{ accent }}) center / 8px 8px no-repeat !important;
    transform: translate(-50%, -50%) !important;
    z-index: 3 !important;
  }

  body.activity-stream:has(#root:empty) #root::after {
    content: "" !important;
    position: absolute !important;
    left: 50% !important;
    top: calc(40% + 34px) !important;
    width: 1px !important;
    height: 20px !important;
    background: color-mix(in srgb, {{ accent }} 28%, transparent) !important;
    z-index: 3 !important;
  }

  body.activity-stream:has(#root:empty)::before {
    content: "ZEN OMARCHY" !important;
    position: absolute !important;
    left: 50% !important;
    top: calc(40% + 66px) !important;
    transform: translateX(-50%) !important;
    z-index: 3 !important;
    font-size: 14px !important;
    font-weight: 700 !important;
    line-height: 1 !important;
    letter-spacing: 0.32em !important;
    text-indent: 0.32em !important;
    color: {{ accent }} !important;
    white-space: nowrap !important;
  }

  /* Keys column */
  body.activity-stream:has(#root:empty)::after {
    content: "CTRL L\A CTRL T\A CTRL TAB\A CTRL W" !important;
    position: absolute !important;
    left: calc(50% - 101px) !important;
    top: calc(40% + 108px) !important;
    width: 66px !important;
    white-space: pre !important;
    text-align: right !important;
    z-index: 3 !important;
    font-size: 12px !important;
    font-weight: 700 !important;
    line-height: 2.0 !important;
    letter-spacing: 0.08em !important;
    color: {{ accent }} !important;
  }

  /* Action labels column */
  html::before {
    content: "COMMAND PALETTE\A NEW TAB\A RECENT TABS\A CLOSE TAB" !important;
    position: absolute !important;
    left: calc(50% - 19px) !important;
    top: calc(40% + 108px) !important;
    white-space: pre !important;
    text-align: left !important;
    z-index: 5 !important;
    font-size: 12px !important;
    font-weight: 500 !important;
    line-height: 2.0 !important;
    letter-spacing: 0.08em !important;
    color: color-mix(in srgb, {{ foreground }} 62%, transparent) !important;
  }
}
