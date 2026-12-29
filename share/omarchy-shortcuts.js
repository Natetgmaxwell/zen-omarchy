// Zen Omarchy · native Omarchy browser shortcuts.
// Gives Zen the same Copy URL (Alt+Shift+L) and Download Video (Alt+Shift+D)
// shortcuts that Omarchy's Chromium extensions provide. The download worker is
// Omarchy's own native host, so its OSD, notification and file handling stay
// shared. Alt+Shift+B keeps Zen's Library toggle one key away.

(() => {
  const procs = new Set();
  let bashFile = null;

  function runShell(command, extraArgs = []) {
    try {
      if (!bashFile) {
        const file = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
        file.initWithPath("/bin/bash");
        if (!file.exists()) {
          return;
        }
        bashFile = file;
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

  function addKey(id, key, handler) {
    const keyset = document.getElementById("mainKeyset");
    if (!keyset || document.getElementById(id)) {
      return;
    }
    const element = document.createXULElement("key");
    element.id = id;
    element.setAttribute("key", key);
    element.setAttribute("modifiers", "alt,shift");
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
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", install, { once: true });
  } else {
    install();
  }
})();
