{lib, ...}: let
  inherit (lib) mkOption types;
  mkToggle = import ./lib/default.nix {inherit lib;};
in {
  options = {
    system = {
      users = mkOption {
        type = types.listOf types.str;
        description = "Users to create";
      };

      admin = mkOption {
        type = types.listOf types.str;
        description = "Users in wheel";
      };

      locale = mkOption {
        type = types.str;
        description = "Default locale";
      };

      timezone = mkOption {
        type = types.str;
        description = "Time zone";
      };

      dotfiles = mkOption {
        type = types.str;
        description = "Path to this flake";
      };

      flatpaks = mkOption {
        type = types.listOf (types.either types.str (types.attrsOf types.anything));
        default = [];
        description = "Flatpaks installed for every user";
      };

      librewolf = mkToggle "LibreWolf";
      discord = mkToggle "Discord";
      mpv = mkToggle "mpv";
      obs = mkToggle "OBS Studio";
      gsr = mkToggle "GPU Screen Recorder";
      zed = mkToggle "Zeditor";
    };

    git = {
      username = mkOption {
        type = types.str;
        description = "Git author name";
      };

      email = mkOption {
        type = types.str;
        description = "Git author email";
      };

      key = mkOption {
        type = types.str;
        description = "SSH signing key, empty disables signing";
      };

      branch = mkOption {
        type = types.str;
        description = "Initial branch for new repos";
      };

      hosts = mkOption {
        type = types.listOf types.str;
        default = ["codeberg.org" "github.com" "gitlab.com"];
        description = "Hosts rewritten to SSH";
      };
    };
  };
}
