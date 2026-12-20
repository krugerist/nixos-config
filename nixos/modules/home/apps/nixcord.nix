{
  lib,
  osConfig,
  ...
}:
lib.isEnabled osConfig "discord" {
  programs.nixcord = {
    enable = true;

    # bye electron
    discord.phoenix = {
      enable = true;
      clientMod = "equicord";
      patch.enable = true;
    };

    # current plugins are just placeholders until equicord devs add them :sob:
    config.plugins.equicordPhoenix = {
      # ui
      addAttachments.enable = true;
      betterActivities.enable = true;
      betterFolders.enable = true;
      betterForwards.enable = true;
      betterGifPicker.enable = true;
      betterMutualServers.enable = true;
      betterPollDetails.enable = true;
      betterRoleContext.enable = true;
      betterRoleDot.enable = true;
      betterSettings.enable = true;
      betterUploadButton.enable = true;
      betterYouTubeEmbeds.enable = true;
      biggerStreamPreview.enable = true;
      clearUrls.enable = true;
      copyUserUrls.enable = true;
      expressionManager.enable = true;
      favoriteEmojiFirst.enable = true;
      imageZoom.enable = true;
      memberCount.enable = true;
      mutualGroupDms.enable = true;
      sendTimestamps.enable = true;
      serverInfo.enable = true;

      # context
      fullSearchContext.enable = true;
      permissionsViewer.enable = true;
      platformIndicators.enable = true;
      reviewDb.enable = true;

      # utils
      alwaysTrust.enable = true;
      crashHandler.enable = true;
      directFileDownload.enable = true;
      fakeNitro.enable = true;
      newGuildSettings.enable = true;
      noTypingAnimation.enable = true;
      silentTyping.enable = true;
      validReply.enable = true;
      validUser.enable = true;

      customIdle = {
        enable = true;
        idleTimeout = 0.0;
      };

      # notifications
      betterSessions.enable = true;
      relationshipNotifier = {
        enable = true;
        notices = true;
      };

      # voice
      callTimer.enable = true;
      disableCallIdle.enable = true;
      voiceDownload.enable = true;
      voiceMessages.enable = true;
    };
  };
}
