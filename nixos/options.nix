{lib, ...}: let
  inherit (lib) mkOption types;

  mkToggle = description:
    mkOption {
      type = types.bool;
      default = false;
      inherit description;
    };
in {
  options = {
    system = {
      users = mkOption {
        type = types.listOf types.str;
        example = ["kg"];
        description = "The people who live here";
      };

      admin = mkOption {
        type = types.listOf types.str;
        example = ["kg"];
        description = "Users allowed to change everything";
      };

      locale = mkOption {
        type = types.str;
        example = "en_US.UTF-8";
        description = "Language and locales";
      };

      timezone = mkOption {
        type = types.str;
        example = "Europe/Vienna";
        description = "Time zone";
      };

      dotfiles = mkOption {
        type = types.str;
        example = "/home/kg/nixos-config";
        description = "Path to this flake";
      };

      flatpaks = mkOption {
        type = types.listOf (types.either types.str (types.attrsOf types.anything));
        default = [];
        example = lib.literalExpression ''["com.obsproject.Studio"]'';
        description = "Flatpak apps installed for every user";
      };

      # opt-in per host
      librewolf = mkToggle "LibreWolf";
      discord = mkToggle "Discord unfortunately";
      mpv = mkToggle "mpv, because it just works";
      obs = mkToggle "OBS Studio";
      gsr = mkToggle "GPU Screen Recorder";
      zed = mkToggle "Zeditor";
    };

    git = {
      username = mkOption {
        type = types.str;
        description = "Name on the commits";
      };

      email = mkOption {
        type = types.str;
        description = "Email on the commits";
      };

      key = mkOption {
        type = types.str;
        description = "SSH key for signing, empty disables it";
      };

      branch = mkOption {
        type = types.str;
        description = "Starting branch for new repos";
      };

      hosts = mkOption {
        type = types.listOf types.str;
        default = ["codeberg.org" "github.com" "gitlab.com"];
        description = "Hosts rewritten to ssh";
      };
    };
  };
}
