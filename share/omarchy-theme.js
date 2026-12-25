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

  function localFile(path) {
    const file = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
    file.initWithPath(path);
    return file;
  }

  const files = {
    chrome: localFile(paths.chrome),
    content: localFile(paths.content),
  };

  // A theme render replaces both CSS files. Reading and decoding ~70KB every
  // 750ms is wasted work when the files have not changed; a synchronous stat
  // costs microseconds, so poll the stamps and only read on a change.
  function stamp(file) {
    try {
      return `${file.lastModifiedTime}:${file.fileSize}`;
    } catch (e) {
      return null;
    }
  }

  const shared = (Services.__omarchyZenThemeState ||= {
    chromeText: null,
    contentText: null,
  });
  const seen = {
    chromeStamp: null,
    contentStamp: null,
    chromeText: null,
    contentText: null,
  };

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
  let queued = false;

  async function refresh() {
    if (document.hidden) {
      return;
    }
    if (busy) {
      queued = true;
      return;
    }
    busy = true;
    try {
      const chromeStamp = stamp(files.chrome);
      const contentStamp = stamp(files.content);
      const chromeChanged =
        chromeStamp !== null && chromeStamp !== seen.chromeStamp;
      const contentChanged =
        contentStamp !== null && contentStamp !== seen.contentStamp;
      if (!chromeChanged && !contentChanged) {
        return;
      }

      if (chromeChanged) {
        const chromeCss = await read(paths.chrome);
        if (chromeCss !== null) {
          if (chromeCss.trim() && chromeCss !== seen.chromeText) {
            const alreadyLoaded =
              shared.chromeText === chromeCss &&
              !!Services.__omarchyZenLiveSheet;
            if (!alreadyLoaded) {
              try {
                replace(
                  "__omarchyZenLiveSheet",
                  '@-moz-document url("chrome://browser/content/browser.xhtml") {\n' +
                    chromeCss +
                    "\n}"
                );
                shared.chromeText = chromeCss;
              } catch (e) {
                // Leave the old stamp in place so the next tick retries.
                throw e;
              }
            }
            seen.chromeText = chromeCss;
          }
          seen.chromeStamp = chromeStamp;
        }
      }

      if (contentChanged) {
        const contentCss = await read(paths.content);
        if (contentCss !== null) {
          if (contentCss.trim() && contentCss !== seen.contentText) {
            const alreadyLoaded =
              shared.contentText === contentCss &&
              !!Services.__omarchyZenLiveContentSheet;
            if (!alreadyLoaded) {
              try {
                replace("__omarchyZenLiveContentSheet", contentCss);
                shared.contentText = contentCss;
              } catch (e) {
                throw e;
              }
            }
            seen.contentText = contentCss;
          }
          seen.contentStamp = contentStamp;
        }
      }
    } finally {
      busy = false;
      if (queued) {
        queued = false;
        refresh();
      }
    }
  }

  let pollTimer = null;
  let scheduleTimer = null;

  function schedule() {
    if (scheduleTimer !== null) {
      return;
    }
    scheduleTimer = window.setTimeout(() => {
      scheduleTimer = null;
      refresh();
    }, 120);
  }

  function startPolling() {
    if (pollTimer === null) {
      pollTimer = window.setInterval(refresh, 750);
    }
  }

  function stopPolling() {
    if (pollTimer !== null) {
      window.clearInterval(pollTimer);
      pollTimer = null;
    }
  }

  function syncVisibility() {
    if (document.hidden) {
      stopPolling();
      if (scheduleTimer !== null) {
        window.clearTimeout(scheduleTimer);
        scheduleTimer = null;
      }
      return;
    }
    startPolling();
    schedule();
  }

  refresh();
  if (!document.hidden) {
    startPolling();
  }
  window.addEventListener("focus", schedule);
  document.addEventListener("visibilitychange", syncVisibility);
  window.addEventListener(
    "unload",
    () => {
      stopPolling();
      if (scheduleTimer !== null) {
        window.clearTimeout(scheduleTimer);
        scheduleTimer = null;
      }
    },
    { once: true }
  );
})();
