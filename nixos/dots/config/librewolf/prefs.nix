{
  # Sync
  "identity.fxaccounts.enabled" = true;
  "services.sync.engine.addons" = false;
  "services.sync.engine.prefs" = false;
  "services.sync.engine.passwords" = false;
  "services.sync.engine.creditcards" = false;

  # Extension storage sync
  "webextensions.storage.sync.enabled" = true;
  "webextensions.storage.sync.serverURL" = "https://webextensions.settings.services.mozilla.com/v1";

  # FPP
  "privacy.fingerprintingProtection" = true;
  "privacy.fingerprintingProtection.overrides" = "+AllTargets,-CSSPrefersColorScheme,-JSDateTimeUTC";
  "privacy.resistFingerprinting" = false;

  # Permissions
  "permissions.default.geo" = 2;
  "permissions.default.camera" = 2;
  "permissions.default.microphone" = 2;
  "permissions.default.desktop-notification" = 2;
  "permissions.default.xr" = 2;

  # Browser settings
  "accessibility.force_disabled" = 1;
  "browser.migrate.bookmarks-file.enabled" = false;
  "browser.sessionstore.resume_from_crash" = false;
  "middlemouse.paste" = false;
  "network.protocol-handler.external.mailto" = false;

  # Display
  "ui.systemUsesDarkTheme" = 1;
  "browser.toolbars.bookmarks.visibility" = "newtab";
  "intl.accept_languages" = "en-US, en";
  "browser.display.use_document_fonts" = 0;
  "widget.gtk.libadwaita-colors.enabled" = false;
  "general.autoScroll" = true;

  # Shutdown overrides
  "privacy.sanitize.sanitizeOnShutdown" = false;
  "privacy.clearOnShutdown_v2.historyFormDataAndDownloads" = true;
  "privacy.clearOnShutdown_v2.browsingHistoryAndDownloads" = true;
  "privacy.clearOnShutdown_v2.formdata" = true;
  "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
}
