{
  # privacy
  "extensions.install_origins.enabled" = true;

  # FPP
  "privacy.fingerprintingProtection" = true;
  "privacy.fingerprintingProtection.overrides" = "+AllTargets,-CSSPrefersColorScheme,-JSDateTimeUTC";
  "privacy.resistFingerprinting" = false;

  # permissions
  "permissions.default.geo" = 2;
  "permissions.default.camera" = 2;
  "permissions.default.microphone" = 2;
  "permissions.default.desktop-notification" = 2;
  "permissions.default.xr" = 2;

  # annoyances
  "accessibility.force_disabled" = 1;
  "browser.migrate.bookmarks-file.enabled" = false;
  "browser.sessionstore.resume_from_crash" = false;
  "middlemouse.paste" = false;
  "network.protocol-handler.external.mailto" = false;

  # appearance
  "browser.toolbars.bookmarks.visibility" = "newtab";
  "intl.accept_languages" = "en-US, en";
  "browser.display.use_document_fonts" = 0;
  "widget.gtk.libadwaita-colors.enabled" = false;
  "general.autoScroll" = true;

  # shutdown overrides
  "privacy.sanitize.sanitizeOnShutdown" = false;
  "privacy.clearOnShutdown_v2.historyFormDataAndDownloads" = true;
  "privacy.clearOnShutdown_v2.browsingHistoryAndDownloads" = true;
  "privacy.clearOnShutdown_v2.formdata" = true;
  "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
}
