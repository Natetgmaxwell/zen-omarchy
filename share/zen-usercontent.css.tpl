/* Zen Omarchy · new tab canvas — ink, monogram mark, keyboard cues */
@-moz-document url("about:newtab"), url("about:home") {
  html, body {
    background: {{ background }} !important;
    color: {{ foreground }} !important;
    font-family: monospace !important;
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
    top: 40% !important;
    width: 300px !important;
    height: 70px !important;
    background-color: {{ accent }} !important;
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
    top: calc(40% + 44px) !important;
    width: 1px !important;
    height: 20px !important;
    background: color-mix(in srgb, {{ accent }} 28%, transparent) !important;
    z-index: 3 !important;
  }
  body.activity-stream:has(#root:empty)::before {
    content: "KEYBOARD-FIRST BROWSER" !important;
    position: absolute !important;
    left: 50% !important;
    top: calc(40% + 76px) !important;
    transform: translateX(-50%) !important;
    z-index: 3 !important;
    font-size: 10px !important;
    font-weight: 600 !important;
    line-height: 1 !important;
    letter-spacing: 0.26em !important;
    text-indent: 0.26em !important;
    color: color-mix(in srgb, {{ foreground }} 58%, transparent) !important;
    white-space: nowrap !important;
  }
  /* Keys column */
  body.activity-stream:has(#root:empty)::after {
    content: "CTRL L\A CTRL TAB" !important;
    position: absolute !important;
    left: calc(50% - 110px) !important;
    top: calc(40% + 116px) !important;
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
    content: "SEARCH OR COMMAND\A RECENT TABS" !important;
    position: absolute !important;
    left: calc(50% - 28px) !important;
    top: calc(40% + 116px) !important;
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
