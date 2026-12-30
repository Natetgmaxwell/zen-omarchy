// Zen Omarchy · fresh-profile first-run page.
// Existing profiles are never shown this page and are never written to. A
// profile qualifies only when its times.json creation stamp is minutes old.
// The dismissal marker is stored only in fresh profiles.

(() => {
  const XHTML = "http://www.w3.org/1999/xhtml";
  const DISMISS_PREF = "zen.omarchy.firstRunDismissed";

  function html(tag, attrs = {}, children = []) {
    const node = document.createElementNS(XHTML, tag);
    for (const [key, value] of Object.entries(attrs)) {
      if (value === null || value === undefined) {
        continue;
      }
      if (key === "class") {
        node.className = value;
      } else if (key === "text") {
        node.textContent = value;
      } else if (key.startsWith("on") && typeof value === "function") {
        node.addEventListener(key.slice(2).toLowerCase(), value);
      } else {
        node.setAttribute(key, value);
      }
    }
    for (const child of children) {
      if (child === null || child === undefined) {
        continue;
      }
      node.appendChild(
        typeof child === "string"
          ? document.createTextNode(child)
          : child
      );
    }
    return node;
  }

  function prefBool(name, fallback = false) {
    try {
      return Services.prefs.getBoolPref(name, fallback);
    } catch (e) {
      return fallback;
    }
  }

  async function isFreshProfile() {
    if (prefBool(DISMISS_PREF, false)) {
      return false;
    }
    try {
      const profileDir = Services.dirsvc.get("ProfD", Ci.nsIFile).path;
      const timesPath = PathUtils.join(profileDir, "times.json");
      if (!(await IOUtils.exists(timesPath))) {
        return false;
      }
      const data = await IOUtils.readJSON(timesPath);
      const created = Number(data?.created || 0);
      // A genuinely new profile is created moments before the first window
      // loads. Existing profiles carry an old times.json creation stamp, so
      // this read-only check never touches them and never writes a pref to
      // an existing profile.
      if (!created || Date.now() - created > 30 * 60 * 1000) {
        return false;
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  function dismiss() {
    try {
      Services.prefs.setBoolPref(DISMISS_PREF, true);
      Services.prefs.savePrefFile(null);
    } catch (e) {}
    const overlay = document.getElementById("zen-omarchy-first-run");
    if (overlay) {
      overlay.remove();
    }
    const restoreFocus = document.getElementById("urlbar-input");
    if (restoreFocus && typeof restoreFocus.focus === "function") {
      try {
        restoreFocus.focus();
      } catch (e) {}
    }
  }

  function openImport() {
    try {
      const { MigrationUtils } = ChromeUtils.importESModule(
        "moz-src:///browser/components/migration/MigrationUtils.sys.mjs"
      );
      const entrypoint =
        MigrationUtils.MIGRATION_ENTRYPOINTS.FIRSTRUN ||
        MigrationUtils.MIGRATION_ENTRYPOINTS.PREFERENCES;
      dismiss();
      MigrationUtils.showMigrationWizard(window, { entrypoint });
      return;
    } catch (e) {}
    dismiss();
    try {
      window.openPreferences("general-migrate");
    } catch (e) {}
  }

  function keyHint(keys, label) {
    return html("div", { class: "zen-omarchy-first-run-key" }, [
      html("span", { class: "zen-omarchy-first-run-kbd", text: keys }),
      html("span", { class: "zen-omarchy-first-run-key-label", text: label }),
    ]);
  }

  function buildOverlay() {
    const overlay = html("div", {
      id: "zen-omarchy-first-run",
      class: "zen-omarchy-first-run",
      role: "dialog",
      "aria-label": "Welcome to Zen Omarchy",
    });

    const card = html("div", { class: "zen-omarchy-first-run-card" }, [
      html("div", { class: "zen-omarchy-first-run-top" }, [
        html("div", { class: "zen-omarchy-first-run-kicker", text: "OMARCHY" }),
        html("h1", {
          class: "zen-omarchy-first-run-title",
          text: "Welcome to Zen Omarchy",
        }),
        html("p", {
          class: "zen-omarchy-first-run-lead",
          text: "A keyboard-first browser that wears your Omarchy theme live. Change the desktop theme and every open window follows, without a restart.",
        }),
      ]),
      html("div", { class: "zen-omarchy-first-run-swatches", "aria-hidden": "true" }, [
        html("span", { class: "zen-omarchy-first-run-swatch omarchy-swatch-bg" }),
        html("span", { class: "zen-omarchy-first-run-swatch omarchy-swatch-surface" }),
        html("span", { class: "zen-omarchy-first-run-swatch omarchy-swatch-accent" }),
        html("span", { class: "zen-omarchy-first-run-swatch omarchy-swatch-fg" }),
      ]),
      html("div", { class: "zen-omarchy-first-run-section-label", text: "KEYS" }),
      html("div", { class: "zen-omarchy-first-run-keys" }, [
        keyHint("Ctrl+L", "Command palette"),
        keyHint("Ctrl+T", "New tab"),
        keyHint("Ctrl+Tab", "Recent tabs"),
        keyHint("Alt+Shift+L", "Copy URL"),
        keyHint("Alt+Shift+D", "Download video"),
        keyHint("Alt+Shift+A", "Install web app"),
        keyHint("Alt+Shift+M", "Web apps"),
        keyHint("Alt+Shift+B", "Library"),
      ]),
      html("div", { class: "zen-omarchy-first-run-section-label", text: "BRING YOUR DATA" }),
      html("p", {
        class: "zen-omarchy-first-run-copy",
        text: "Import bookmarks, history, passwords and extensions from another browser. Your existing Zen profiles are left alone.",
      }),
      html("div", { class: "zen-omarchy-first-run-actions" }, [
        html("button", {
          class: "zen-omarchy-first-run-button zen-omarchy-first-run-button-primary",
          text: "Import from another browser",
          onclick: openImport,
        }),
        html("button", {
          class: "zen-omarchy-first-run-button",
          text: "Start using Zen Omarchy",
          onclick: dismiss,
        }),
      ]),
      html("div", {
        class: "zen-omarchy-first-run-foot",
        text: "Theme: Omarchy active palette · Font: Omarchy terminal family · Corners: Hyprland live rounding",
      }),
    ]);
    overlay.appendChild(card);
    return overlay;
  }

  async function showIfFresh() {
    try {
      if (!(await isFreshProfile())) {
        return;
      }
      if (Services.__omarchyFirstRunShown || document.getElementById("zen-omarchy-first-run")) {
        return;
      }
      Services.__omarchyFirstRunShown = true;
      const overlay = buildOverlay();
      document.documentElement.appendChild(overlay);
    } catch (e) {}
  }

  if (document.readyState === "complete") {
    showIfFresh();
  } else {
    window.addEventListener("load", showIfFresh, { once: true });
  }
})();
