// Zen Omarchy · native Omarchy browser shortcuts and web-app actions.
// Gives Zen the same Copy URL (Alt+Shift+L) and Download Video (Alt+Shift+D)
// shortcuts that Omarchy's Chromium extensions provide. The download worker is
// Omarchy's own native host, so its OSD, notification and file handling stay
// shared. Alt+Shift+B keeps Zen's Library toggle one key away; Alt+Shift+A
// installs the current page as an Omarchy web app and Alt+Shift+M opens the
// in-browser web-app manager.

(() => {
  const XHTML = "http://www.w3.org/1999/xhtml";
  const procs = new Set();
  let bashFile = null;

  function localFile(path) {
    const file = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
    file.initWithPath(path);
    return file;
  }

  function ensureBash() {
    if (!bashFile) {
      try {
        const file = localFile("/bin/bash");
        if (file.exists()) {
          bashFile = file;
        }
      } catch (e) {}
    }
    return bashFile;
  }

  function runShell(command, extraArgs = []) {
    try {
      if (!ensureBash()) {
        return;
      }
      const proc = Cc["@mozilla.org/process/util;1"].createInstance(
        Ci.nsIProcess
      );
      proc.init(bashFile);
      const args = ["-c", command, "zen-omarchy", ...extraArgs];
      const observer = {
        observe() {
          procs.delete(proc);
        },
      };
      procs.add(proc);
      proc.runAsync(args, args.length, observer, false);
    } catch (e) {}
  }

  function copyCurrentURL() {
    let url = "";
    try {
      url = window.gBrowser.currentURI.spec;
    } catch (e) {
      return;
    }
    if (!url) {
      return;
    }
    try {
      Cc["@mozilla.org/widget/clipboardhelper;1"]
        .getService(Ci.nsIClipboardHelper)
        .copyString(url);
    } catch (e) {
      return;
    }
    runShell(
      'if command -v omarchy-notification-send >/dev/null 2>&1; then ' +
        'headline="$(omarchy-i18n clipboard.urlCopied 2>/dev/null || true)"; ' +
        '[ -n "$headline" ] || headline="URL copied"; ' +
        'omarchy-notification-send -g 󰅍 "$headline" >/dev/null 2>&1 || true; fi'
    );
  }

  function downloadCurrentVideo() {
    let uri;
    try {
      uri = window.gBrowser.currentURI;
    } catch (e) {
      return;
    }
    if (!uri || !(uri.schemeIs("http") || uri.schemeIs("https"))) {
      return;
    }
    runShell(
      'if command -v omarchy-chromium-ytdlp-host >/dev/null 2>&1; then ' +
        'setsid -f omarchy-chromium-ytdlp-host --download "$1" ' +
        "</dev/null >/dev/null 2>&1; fi",
      [uri.spec]
    );
  }

  function webappBinaryPath() {
    const home = Services.dirsvc.get("Home", Ci.nsIFile).path;
    for (const candidate of [
      "/usr/bin/zen-omarchy-webapp",
      `${home}/.local/bin/zen-omarchy-webapp`,
    ]) {
      try {
        const file = localFile(candidate);
        if (file.exists() && file.isExecutable()) {
          return candidate;
        }
      } catch (e) {}
    }
    return null;
  }

  function tempResultPath() {
    const name = `zen-omarchy-webapp-${Date.now()}-${Math.random()
      .toString(36)
      .slice(2)}.json`;
    return Services.dirsvc.get("TmpD", Ci.nsIFile).path + "/" + name;
  }

  // Run the web-app helper without blocking the UI, capture stdout/stderr in a
  // temp file, then hand the parsed JSON or error text back to the caller.
  function runWebapp(args, callback) {
    const binary = webappBinaryPath();
    if (!binary || !ensureBash()) {
      callback({ ok: false, error: "zen-omarchy-webapp is not installed" });
      return;
    }
    const outPath = tempResultPath();
    const script =
      'exe="$1"; out="$2"; shift 2; "$exe" "$@" > "$out" 2>&1';
    let proc;
    try {
      proc = Cc["@mozilla.org/process/util;1"].createInstance(Ci.nsIProcess);
      proc.init(bashFile);
    } catch (e) {
      callback({ ok: false, error: String(e) });
      return;
    }
    const processArgs = [
      "-c",
      script,
      "zen-omarchy-webapp",
      binary,
      outPath,
      ...args,
    ];
    let finished = false;
    const finish = async exitCode => {
      if (finished) {
        return;
      }
      finished = true;
      procs.delete(proc);
      let text = "";
      try {
        text = await IOUtils.readUTF8(outPath);
      } catch (e) {}
      try {
        await IOUtils.remove(outPath, { ignoreAbsent: true });
      } catch (e) {}
      let parsed = null;
      try {
        parsed = JSON.parse(text.trim());
      } catch (e) {}
      if (parsed && typeof parsed === "object") {
        parsed.exitCode = exitCode;
        if (typeof parsed.ok !== "boolean") {
          parsed.ok = exitCode === 0;
        }
        callback(parsed);
      } else if (exitCode === 0) {
        callback({ ok: true, exitCode, output: text.trim() });
      } else {
        callback({
          ok: false,
          exitCode,
          error: text.trim() || `zen-omarchy-webapp exited with ${exitCode}`,
        });
      }
    };
    const observer = {
      observe(subject, topic, data) {
        if (topic === "process-finished" || topic === "process-failed") {
          let code = topic === "process-finished" ? 0 : 1;
          try {
            const exitValue = subject.exitValue;
            if (typeof exitValue === "number") {
              code = exitValue;
            }
          } catch (e) {}
          finish(code);
        }
      },
    };
    procs.add(proc);
    try {
      proc.runAsync(processArgs, processArgs.length, observer, false);
    } catch (e) {
      procs.delete(proc);
      callback({ ok: false, error: String(e) });
    }
  }

  function notifyError(headline, body) {
    runShell(
      'if command -v omarchy-notification-send >/dev/null 2>&1; then ' +
        'omarchy-notification-send -u normal -g 󰏖 "$1" "$2" ' +
        ">/dev/null 2>&1 || true; fi",
      [headline, body || ""]
    );
  }

  function currentHttpURL() {
    try {
      const uri = window.gBrowser.currentURI;
      if (uri && (uri.schemeIs("http") || uri.schemeIs("https"))) {
        return uri.spec;
      }
    } catch (e) {}
    return "";
  }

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
      } else if (key === "style") {
        node.setAttribute("style", value);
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

  function ensureManagerPanel() {
    let panel = document.getElementById("zen-omarchy-manager-panel");
    if (panel) {
      return panel;
    }
    panel = document.createXULElement("panel");
    panel.id = "zen-omarchy-manager-panel";
    panel.setAttribute("class", "omarchy-panel");
    panel.setAttribute("orient", "vertical");
    panel.setAttribute("type", "arrow");
    panel.setAttribute("consumeoutsideclicks", "false");
    panel.setAttribute("noautofocus", "false");
    const root = html("div", { class: "omarchy-panel-root" });
    panel.appendChild(root);
    const popupSet =
      document.getElementById("mainPopupSet") || document.documentElement;
    popupSet.appendChild(panel);
    return panel;
  }

  let managerContext = null;

  function openWebAppManager(initialStatus = null) {
    const panel = ensureManagerPanel();
    const root = panel.firstElementChild;
    root.textContent = "";

    const closeButton = html("button", {
      class: "omarchy-button omarchy-button-ghost",
      text: "Close",
      onclick: () => panel.hidePopup(),
    });
    const header = html("div", { class: "omarchy-panel-header" }, [
      html("div", {}, [
        html("div", { class: "omarchy-kicker", text: "OMARCHY" }),
        html("h2", { class: "omarchy-panel-title", text: "Web Apps" }),
        html("p", {
          class: "omarchy-panel-subtitle",
          text: "Install pages as launcher apps. Each one opens in a pure-page Zen Omarchy window.",
        }),
      ]),
      closeButton,
    ]);

    const pageURL = currentHttpURL();
    const status = html("div", {
      class: "omarchy-status",
      text: initialStatus || "",
    });
    if (!initialStatus) {
      status.hidden = true;
    }
    const setStatus = (text, error = false) => {
      status.textContent = text || "";
      status.hidden = !text;
      status.classList.toggle("omarchy-status-error", !!error);
    };

    const installButton = html("button", {
      class: "omarchy-button omarchy-button-primary",
      text: "Install as Omarchy Web App",
      disabled: pageURL ? null : "disabled",
      onclick: () => {
        if (!pageURL) {
          return;
        }
        setStatus("Installing the current page…");
        runWebapp(["install", pageURL, "--json"], result => {
          if (result && result.ok) {
            setStatus(`Installed ${result.name || "web app"}.`);
            refreshApps();
          } else {
            setStatus(
              (result && result.error) || "Could not install this page.",
              true
            );
          }
        });
      },
    });

    const currentSection = html("div", { class: "omarchy-card" }, [
      html("div", { class: "omarchy-card-label", text: "CURRENT PAGE" }),
      html("div", {
        class: "omarchy-current-url",
        text: pageURL || "No http(s) page is open in this tab.",
      }),
      html("div", { class: "omarchy-button-row" }, [
        installButton,
        html("button", {
          class: "omarchy-button",
          text: "Reload list",
          onclick: () => refreshApps(),
        }),
      ]),
    ]);

    const list = html("div", { class: "omarchy-app-list" });
    root.append(header, status, currentSection, list);

    const renderApps = apps => {
      list.textContent = "";
      if (!apps || !apps.length) {
        list.appendChild(
          html("div", {
            class: "omarchy-empty",
            text: "No Omarchy web apps installed yet.",
          })
        );
        return;
      }
      for (const app of apps) {
        const initial = (app.name || app.url || "W").trim().charAt(0).toUpperCase();
        const badge = html("div", { class: "omarchy-app-icon", text: initial });
        const row = html("div", { class: "omarchy-app-row" }, [
          badge,
          html("div", { class: "omarchy-app-info" }, [
            html("div", {
              class: "omarchy-app-name",
              text: app.name || app.url,
            }),
            html("div", {
              class: "omarchy-app-url",
              text: app.url || "",
            }),
          ]),
          html("div", { class: "omarchy-button-row" }, [
            html("button", {
              class: "omarchy-button",
              text: "Open",
              title: "Launch in its own window",
              onclick: () => {
                runWebapp([app.url], result => {
                  if (result && result.ok === false && result.error) {
                    setStatus(result.error, true);
                  }
                });
              },
            }),
            app.removable
              ? html("button", {
                  class: "omarchy-button omarchy-button-danger",
                  text: "Remove",
                  onclick: () => {
                    runWebapp(["remove", app.url, "--json"], result => {
                      if (result && result.ok) {
                        setStatus(`Removed ${app.name || app.url}.`);
                        refreshApps(true);
                      } else {
                        setStatus(
                          (result && result.error) || "Could not remove web app.",
                          true
                        );
                      }
                    });
                  },
                })
              : null,
          ]),
        ]);
        if (!app.removable) {
          row.classList.add("omarchy-app-system");
          row.title = "System web app entry";
        }
        list.appendChild(row);
      }
    };

    const refreshApps = keepStatus => {
      if (!keepStatus) {
        // Keep the current status text; just reload the list.
      }
      runWebapp(["list", "--json"], result => {
        if (result && result.ok && Array.isArray(result.apps)) {
          renderApps(result.apps);
        } else if (!status.textContent) {
          setStatus((result && result.error) || "Could not list web apps.", true);
          renderApps([]);
        } else {
          renderApps([]);
        }
      });
    };
    managerContext = { refreshApps, setStatus };
    refreshApps(true);

    panel.hidden = false;
    try {
      const x = Math.max(24, Math.round((window.screen.availWidth - 620) / 2));
      const y = Math.max(32, Math.round(window.screen.availHeight * 0.12));
      panel.openPopupAtScreen(x, y, false);
    } catch (e) {
      try {
        panel.openPopup(null, "overlap", 0, 0, false, false);
      } catch (e2) {}
    }
  }

  function installCurrentWebApp() {
    const url = currentHttpURL();
    if (!url) {
      notifyError(
        "Cannot install this page",
        "Open an http or https page first."
      );
      return;
    }
    runWebapp(["install", url, "--json"], result => {
      if (result && result.ok) {
        openWebAppManager(`Installed ${result.name || "web app"}.`);
      } else {
        openWebAppManager(
          (result && result.error) || "Could not install this page."
        );
      }
    });
  }

  window.omarchyInstallCurrentWebApp = installCurrentWebApp;
  window.omarchyOpenWebAppManager = () => openWebAppManager();

  function addKey(id, key, handler, modifiers = "alt,shift") {
    const keyset = document.getElementById("mainKeyset");
    if (!keyset || document.getElementById(id)) {
      return;
    }
    const element = document.createXULElement("key");
    element.id = id;
    element.setAttribute("key", key);
    element.setAttribute("modifiers", modifiers);
    element.addEventListener("command", handler);
    keyset.appendChild(element);
  }

  function install() {
    const libraryKey = document.getElementById("zen-library-toggle");
    if (libraryKey) {
      libraryKey.setAttribute("key", "B");
    }
    addKey("zen-omarchy-copy-url", "L", copyCurrentURL);
    addKey("zen-omarchy-download-video", "D", downloadCurrentVideo);
    addKey(
      "zen-omarchy-install-webapp",
      "A",
      installCurrentWebApp
    );
    addKey("zen-omarchy-manage-webapps", "M", () => openWebAppManager());
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", install, { once: true });
  } else {
    install();
  }
})();
