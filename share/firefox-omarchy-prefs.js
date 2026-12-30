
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

// Skip onboarding and update-panel noise. The fresh-profile first-run page is
// separate and gated by profile age in omarchy-first-run.js.
pref("zen.welcome-screen.seen", true);
pref("browser.aboutwelcome.enabled", false);
pref("zen.updates.show-update-notification", false);
pref("browser.messaging-system.whatsNewPanel.enabled", false);

// Keyboard-first tab switching and a quiet new tab.
pref("browser.ctrlTab.sortByRecentlyUsed", true);
pref("browser.newtabpage.activity-stream.showSponsored", false);
pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
pref("browser.newtabpage.activity-stream.unifiedAds.tiles.enabled", false);
pref("browser.newtabpage.activity-stream.unifiedAds.spocs.enabled", false);
pref("browser.newtabpage.activity-stream.unifiedAds.adsFeed.enabled", false);

// Quiet privacy defaults: no promotional feeds, recommendations or telemetry
// pings, and tracking protection plus Total Cookie Protection on by default.
pref("browser.newtabpage.activity-stream.unifiedAds.ohttp.enabled", false);
pref("browser.newtabpage.activity-stream.telemetry.privatePing.enabled", false);
pref("browser.newtabpage.activity-stream.feeds.snippets", false);
pref("browser.newtabpage.activity-stream.feeds.section.highlights", false);
pref("browser.newtabpage.activity-stream.showSponsoredCheckboxes", false);
pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);
pref("browser.discovery.enabled", false);
pref("extensions.htmlaboutaddons.recommendations.enabled", false);
pref("browser.urlbar.suggest.quicksuggest.all", false);
pref("browser.urlbar.suggest.trending", false);
pref("browser.urlbar.suggest.weather", false);
pref("browser.urlbar.suggest.sports", false);
pref("browser.urlbar.suggest.yelp", false);
pref("browser.urlbar.suggest.yelpRealtime", false);
pref("browser.urlbar.suggest.addons", false);
pref("browser.urlbar.suggest.mdn", false);
pref("browser.urlbar.suggest.realtimeOptIn", false);
pref("browser.urlbar.suggest.importantDates", false);
pref("datareporting.usage.uploadEnabled", false);
pref("privacy.trackingprotection.enabled", true);
pref("privacy.trackingprotection.pbmode.enabled", true);
pref("privacy.trackingprotection.socialtracking.enabled", true);
pref("privacy.trackingprotection.emailtracking.enabled", true);
pref("privacy.trackingprotection.fingerprinting.enabled", true);
pref("privacy.trackingprotection.cryptomining.enabled", true);
pref("privacy.donottrackheader.enabled", true);
pref("privacy.globalprivacycontrol.enabled", true);
pref("privacy.fingerprintingProtection", true);
pref("network.cookie.cookieBehavior", 5);

// Wayland, hardware acceleration, portals and touchpad/IME support.
pref("media.hardware-video-decoding.enabled", true);
pref("media.webrtc.capture.allow-pipewire", true);
pref("media.webrtc.camera.allow-pipewire", true);
pref("widget.use-xdg-desktop-portal.file-picker", 1);
pref("widget.use-xdg-desktop-portal.mime-handler", 1);
pref("widget.use-xdg-desktop-portal.open-uri", 1);
pref("widget.use-xdg-desktop-portal.location", 1);
pref("widget.use-xdg-desktop-portal.settings", 1);
pref("widget.use-xdg-desktop-portal.notification", 1);
pref("apz.gtk.touchpad_pinch.enabled", true);
pref("apz.gtk.touchpad_pinch.three_fingers.enabled", true);
pref("widget.swipe.touchscreen.enabled", true);

// MPRIS / hardware media keys and Zen's media controls.
pref("media.hardwaremediakeys.enabled", true);
pref("zen.mediacontrols.enabled", true);

// Widevine: use Omarchy's system-installed CDM, the same one Firefox uses.
// The version is read from the installed manifest at startup
// (omarchy-widevine.js), so a widevine package update needs no browser rebuild.
pref("media.gmp-widevinecdm.visible", true);
pref("media.gmp-widevinecdm.enabled", true);
pref("media.gmp-widevinecdm.autoupdate", false);
pref("media.eme.enabled", true);
pref("media.eme.encrypted-media-encryption-scheme.enabled", true);
