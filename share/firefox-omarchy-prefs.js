
// ---- Zen Omarchy fork defaults ----
// Command palette: search, URL, tabs only — no redundant quick actions like "New Tab".
pref("browser.urlbar.suggest.quickactions", false);
pref("browser.urlbar.quickactions.enabled", false);
pref("zen.urlbar.suggestions.quick-actions", false);
pref("zen.urlbar.behavior", "float");
pref("zen.urlbar.show-domain-only-in-sidebar", true);

// Simplicity: new tabs are keyboard-only. No row, no button.
pref("zen.tabs.show-newtab-vertical", false);
pref("zen.view.show-newtab-button-top", false);
pref("zen.view.show-clear-tabs-button", false);

// Web apps: Firefox Taskbar Tabs, styled as pure page windows by the theme.
pref("browser.taskbarTabs.enabled", true);

// Omarchy chrome: Hyprland owns window opacity and blur.
// Keep Zen's own acrylic and Linux transparency off to avoid double layers.
pref("zen.view.window.scheme", 0);
pref("zen.theme.acrylic-sidebar", false);
pref("zen.theme.acrylic-urlbar", false);
pref("zen.widget.linux.transparency", false);
pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Skip onboarding and update-panel noise.
pref("zen.welcome-screen.seen", true);
pref("browser.aboutwelcome.enabled", false);
pref("zen.updates.show-update-notification", false);

// Keyboard-first tab switching and a quiet new tab.
pref("browser.ctrlTab.sortByRecentlyUsed", true);
pref("browser.newtabpage.activity-stream.showSponsored", false);
pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
pref("browser.newtabpage.activity-stream.unifiedAds.tiles.enabled", false);
pref("browser.newtabpage.activity-stream.unifiedAds.spocs.enabled", false);
pref("browser.newtabpage.activity-stream.unifiedAds.adsFeed.enabled", false);

// Widevine: use Omarchy's system-installed CDM, the same one Firefox uses.
pref("media.gmp-widevinecdm.version", "4.10.2891.0");
pref("media.gmp-widevinecdm.visible", true);
pref("media.gmp-widevinecdm.enabled", true);
pref("media.gmp-widevinecdm.autoupdate", false);
pref("media.eme.enabled", true);
pref("media.eme.encrypted-media-encryption-scheme.enabled", true);
