// Zen Omarchy · dynamic system Widevine discovery.
// The launcher puts Omarchy's system-installed CDM on MOZ_GMP_PATH. Its manifest
// version changes when the widevine package updates, so read the installed
// manifest at startup instead of hard-coding a version in browser prefs.

(() => {
  const env = Cc["@mozilla.org/process/environment;1"].getService(
    Ci.nsIEnvironment
  );
  const paths = new Set();
  const gmpPath = env.get("MOZ_GMP_PATH") || "";
  for (const entry of gmpPath.split(":")) {
    if (entry) {
      paths.add(entry);
    }
  }
  paths.add("/opt/WidevineCdm/firefox/gmp-widevinecdm/system-installed");
  paths.add("/usr/lib/WidevineCdm/firefox/gmp-widevinecdm/system-installed");

  async function discover() {
    for (const directory of paths) {
      const manifestPath = PathUtils.join(directory, "manifest.json");
      try {
        if (!(await IOUtils.exists(manifestPath))) {
          continue;
        }
        const manifest = await IOUtils.readJSON(manifestPath);
        const version = manifest && typeof manifest.version === "string"
          ? manifest.version.trim()
          : "";
        if (!version) {
          continue;
        }
        const current = Services.prefs.getStringPref(
          "media.gmp-widevinecdm.version",
          ""
        );
        if (current !== version) {
          Services.prefs.setStringPref("media.gmp-widevinecdm.version", version);
        }
        Services.prefs.setBoolPref("media.gmp-widevinecdm.enabled", true);
        Services.prefs.setBoolPref("media.gmp-widevinecdm.visible", true);
        Services.prefs.setBoolPref("media.gmp-widevinecdm.autoupdate", false);
        return;
      } catch (e) {}
    }
  }

  discover();
})();
