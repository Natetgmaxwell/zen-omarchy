// Zen Omarchy · live Omarchy theme watcher.
// Runs inside the fork's browser.xhtml and swaps AGENT_SHEETs in place when
// `omarchy theme set` updates the rendered theme CSS. No Marionette/WebDriver
// session is started, so navigator.webdriver stays false.

(() => {
  const sss = Cc["@mozilla.org/content/style-sheet-service;1"].getService(
    Ci.nsIStyleSheetService
  );
  const AGENT = Ci.nsIStyleSheetService.AGENT_SHEET;
  const home = Services.dirsvc.get("Home", Ci.nsIFile).path;
  const themeDir = `${home}/.local/state/omarchy/current/theme`;
  const paths = {
    chrome: `${themeDir}/zen-userchrome.css`,
    content: `${themeDir}/zen-usercontent.css`,
  };

  const shared = (Services.__omarchyZenThemeState ||= {
    chromeText: null,
    contentText: null,
  });
  const applied = { chromeText: null, contentText: null };

  function replace(key, body) {
    const previous = Services[key];
    if (previous) {
      try {
        sss.unregisterSheet(Services.io.newURI(previous), AGENT);
      } catch (e) {}
      Services[key] = null;
    }
    if (!body || !body.trim()) {
      return;
    }
    const uri = Services.io.newURI(
      "data:text/css;charset=utf-8," + encodeURIComponent(body)
    );
    sss.loadAndRegisterSheet(uri, AGENT);
    Services[key] = uri.spec;
  }

  async function read(path) {
    try {
      return await IOUtils.readUTF8(path);
    } catch (e) {
      return null;
    }
  }

  let busy = false;
  let queuedForce = false;

  async function refresh(force = false) {
    if (document.hidden) {
      return;
    }
    if (busy) {
      queuedForce ||= force;
      return;
    }
    busy = true;
    try {
      const [chromeCss, contentCss] = await Promise.all([
        read(paths.chrome),
        read(paths.content),
      ]);
      if (chromeCss?.trim() && (force || chromeCss !== applied.chromeText)) {
        const alreadyLoaded =
          !force &&
          shared.chromeText === chromeCss &&
          !!Services.__omarchyZenLiveSheet;
        if (alreadyLoaded) {
          applied.chromeText = chromeCss;
        } else {
          try {
            replace(
              "__omarchyZenLiveSheet",
              '@-moz-document url("chrome://browser/content/browser.xhtml") {\n' +
                chromeCss +
                "\n}"
            );
            shared.chromeText = chromeCss;
            applied.chromeText = chromeCss;
          } catch (e) {}
        }
      }
      if (contentCss?.trim() && (force || contentCss !== applied.contentText)) {
        const alreadyLoaded =
          !force &&
          shared.contentText === contentCss &&
          !!Services.__omarchyZenLiveContentSheet;
        if (alreadyLoaded) {
          applied.contentText = contentCss;
        } else {
          try {
            replace("__omarchyZenLiveContentSheet", contentCss);
            shared.contentText = contentCss;
            applied.contentText = contentCss;
          } catch (e) {}
        }
      }
    } finally {
      busy = false;
      if (queuedForce) {
        queuedForce = false;
        refresh(true);
      }
    }
  }

  const schedule = (force) => window.setTimeout(() => refresh(force), 120);

  refresh();
  const timer = window.setInterval(refresh, 750);
  window.addEventListener("focus", () => schedule(false));
  document.addEventListener("visibilitychange", () => {
    if (!document.hidden) {
      schedule(true);
    }
  });
  window.addEventListener(
    "unload",
    () => {
      window.clearInterval(timer);
    },
    { once: true }
  );
})();
