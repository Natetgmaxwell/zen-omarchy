// Zen Omarchy · remote content theme parent actor.
// Tracks every content window whose document can need Omarchy theming (new
// tab, reader mode, error pages, PDF viewer) and forwards live theme changes
// from the browser window's theme watcher.

const liveActors = new Set();
let currentTheme = null;

export class ZenOmarchyThemeParent extends JSWindowActorParent {
  constructor() {
    super();
    liveActors.add(this);
  }

  didDestroy() {
    liveActors.delete(this);
  }

  receiveMessage(message) {
    if (message.name === "OmarchyTheme:GetTheme") {
      return currentTheme;
    }
    return undefined;
  }
}

export function setOmarchyTheme(theme) {
  currentTheme = theme;
  for (const actor of Array.from(liveActors)) {
    try {
      actor.sendAsyncMessage("OmarchyTheme:Theme", theme);
    } catch (e) {
      liveActors.delete(actor);
    }
  }
}
