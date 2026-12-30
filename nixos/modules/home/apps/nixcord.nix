{
  lib,
  system,
  ...
}:
lib.mkIf system.discord {
  programs.nixcord = {
    enable = true;

    # avoid electron
    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };

    config.plugins.sunbird = {
      blur-nsfw.enable = true;
      bigger-stream-preview.enable = true;
      clear-urls.enable = true;
      copy-user-urls.enable = true;
      member-count.enable = true;
      native-titlebar.enable = true;
      send-timestamps.enable = true;
      server-details.enable = true;

      permissions-viewer.enable = true;
      platform-indicators.enable = true;
      translate.enable = true;
      reviewdb.enable = true;

      fakenitro.enable = true;
      silent-typing.enable = true;
      valid-user.enable = true;
      view-icons.enable = true;
      view-raw.enable = true;
      message-logger.enable = true;

      relationship-notifier.enable = true;

      no-f1.enable = true;
      no-ads.enable = true;
      no-animations.enable = true;
      no-profile-themes.enable = true;
      no-telemetry.enable = true;

      call-timer.enable = true;
      disable-call-idle.enable = true;
    };
  };
}
