{
  lib,
  osConfig,
  ...
}:
lib.mkIf osConfig.system.discord {
  programs.nixcord = {
    enable = true;

    # bye electron
    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };

    # pluhins
    config.plugins.sunbird = {
      # ui
      blur-nsfw.enable = true;
      bigger-stream-preview.enable = true;
      clear-urls.enable = true;
      copy-user-urls.enable = true;
      member-count.enable = true;
      native-titlebar.enable = true;
      send-timestamps.enable = true;
      server-details.enable = true;

      # context
      permissions-viewer.enable = true;
      platform-indicators.enable = true;
      translate.enable = true;
      reviewdb.enable = true;

      # utils
      fakenitro.enable = true;
      silent-typing.enable = true;
      valid-user.enable = true;
      view-icons.enable = true;
      view-raw.enable = true;
      message-logger.enable = true;

      # notifications
      relationship-notifier.enable = true;

      # cleanup
      no-f1.enable = true;
      no-ads.enable = true;
      no-animations.enable = true;
      no-profile-themes.enable = true;
      no-telemetry.enable = true;

      # voice
      call-timer.enable = true;
      disable-call-idle.enable = true;
    };
  };
}
