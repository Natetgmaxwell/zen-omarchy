// Zen Omarchy · remote content theme child actor.
// Parent-process AGENT_SHEETs stop at the process boundary, so documents that
// Gecko renders in a content process (the new tab canvas, reader mode, error
// screens and the PDF viewer) receive their Omarchy rules here instead. Rules
// are injected only into recognised browser-owned documents, never web pages.
//
// Constructed stylesheets are used instead of <style> elements because
// browser-owned pages ship strict CSPs (e.g. default-src chrome:) that block
// inline style elements, including inside chrome actors.

const STYLE_ID = "zen-omarchy-remote-style";

function documentKind(doc) {
  let uri = "";
  try {
    uri = doc.documentURI || "";
  } catch (e) {
    return null;
  }
  if (uri.startsWith("about:reader")) {
    return "reader";
  }
  if (uri.startsWith("about:newtab") || uri.startsWith("about:home")) {
    return "newtab";
  }
  if (uri.startsWith("about:pdf")) {
    return "pdf";
  }
  if (
    /^about:(neterror|certerror|blocked|tabcrashed|restartrequired|sessionrestore)/.test(
      uri
    )
  ) {
    return "error";
  }
  try {
    if (
      doc.contentType === "application/pdf" &&
      (doc.getElementById("viewerContainer") ||
        doc.getElementById("outerContainer") ||
        doc.querySelector("pdf-viewer"))
    ) {
      return "pdf";
    }
  } catch (e) {}
  return null;
}

export class ZenOmarchyThemeChild extends JSWindowActorChild {
  constructor() {
    super();
    this._theme = null;
    this._sheet = null;
    this._sheetWin = null;
    this._sheetKind = null;
    this._sheetText = null;
  }

  actorCreated() {
    this.refreshTheme();
  }

  async refreshTheme() {
    try {
      const theme = await this.sendQuery("OmarchyTheme:GetTheme");
      if (!theme) {
        return;
      }
      if (this._theme && theme.rev < this._theme.rev) {
        return;
      }
      this._theme = theme;
      this.apply();
    } catch (e) {}
  }

  receiveMessage(message) {
    if (message.name !== "OmarchyTheme:Theme") {
      return;
    }
    const theme = message.data;
    if (!theme || typeof theme.rev !== "number") {
      return;
    }
    if (this._theme && theme.rev < this._theme.rev) {
      return;
    }
    this._theme = theme;
    this.apply();
  }

  handleEvent(event) {
    switch (event.type) {
      case "DOMDocElementInserted":
      case "DOMContentLoaded":
      case "pageshow":
      case "load":
        this.apply();
        break;
    }
  }

  apply() {
    const theme = this._theme;
    if (!theme || !theme.blocks) {
      return;
    }
    let doc;
    try {
      doc = this.document;
    } catch (e) {
      return;
    }
    if (!doc || !doc.documentElement) {
      return;
    }
    const kind = documentKind(doc);
    if (!kind) {
      return;
    }
    const css = theme.blocks[kind];
    if (!css || !css.trim()) {
      return;
    }
    const win = doc.defaultView;
    if (!win) {
      return;
    }
    try {
      if (this._sheetWin !== win) {
        this._sheet = new win.CSSStyleSheet();
        this._sheetWin = win;
        this._sheetKind = null;
        this._sheetText = null;
      }
      if (this._sheetKind !== kind || this._sheetText !== css) {
        this._sheet.replaceSync(css);
        this._sheetKind = kind;
        this._sheetText = css;
      }
      const adopted = doc.adoptedStyleSheets;
      if (!adopted.includes(this._sheet)) {
        doc.adoptedStyleSheets = [...adopted, this._sheet];
      }
      // Remove any inline style left by an older build of this actor.
      const legacy = doc.getElementById(STYLE_ID);
      if (legacy) {
        legacy.remove();
      }
    } catch (e) {
      // Fallback for documents whose principal rejects constructed sheets.
      let style = null;
      try {
        style = doc.getElementById(STYLE_ID);
      } catch (e2) {}
      if (!style) {
        if (!doc.head && !doc.documentElement) {
          return;
        }
        style = doc.createElement("style");
        style.id = STYLE_ID;
        try {
          (doc.head || doc.documentElement).appendChild(style);
        } catch (e2) {
          return;
        }
      }
      if (
        style.getAttribute("data-zen-omarchy-kind") !== kind ||
        style.textContent !== css
      ) {
        style.setAttribute("data-zen-omarchy-kind", kind);
        style.textContent = css;
      }
    }
  }
}
