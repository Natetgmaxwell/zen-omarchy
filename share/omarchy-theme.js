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

  function replace(key, body) {
    const previous = Services[key];
    if (!body || !body.trim()) {
      if (previous) {
        try {
          sss.unregisterSheet(Services.io.newURI(previous), AGENT);
        } catch (e) {}
        Services[key] = null;
      }
      return;
    }
    const uri = Services.io.newURI(
      "data:text/css;charset=utf-8," + encodeURIComponent(body)
    );
    // Register the new sheet before dropping the old one, so a failed reload
    // never leaves an open window unstyled.
    sss.loadAndRegisterSheet(uri, AGENT);
    if (previous && previous !== uri.spec) {
      try {
        sss.unregisterSheet(Services.io.newURI(previous), AGENT);
      } catch (e) {}
    }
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
  async function refresh() {
    if (busy) {
      return;
    }
    busy = true;
    try {
      const [chromeCss, contentCss] = await Promise.all([
        read(paths.chrome),
        read(paths.content),
      ]);
      if (chromeCss?.trim() && chromeCss !== shared.chromeText) {
        try {
          replace(
            "__omarchyZenLiveSheet",
            '@-moz-document url("chrome://browser/content/browser.xhtml") {\n' +
              chromeCss +
              "\n}"
          );
          shared.chromeText = chromeCss;
        } catch (e) {}
      }
      if (contentCss?.trim() && contentCss !== shared.contentText) {
        try {
          replace("__omarchyZenLiveContentSheet", contentCss);
          shared.contentText = contentCss;
        } catch (e) {}
      }
    } finally {
      busy = false;
    }
  }

  refresh();
  const timer = window.setInterval(refresh, 750);
  window.addEventListener("unload", () => window.clearInterval(timer), {
    once: true,
  });
})();
