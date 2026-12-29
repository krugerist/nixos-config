{lib, system, ...}: let
  zedSettings = builtins.fromJSON (builtins.readFile ../../../dots/config/zed/settings.json);
in
  lib.mkIf system.zed {
    programs.zed-editor = {
      enable = true;
      defaultEditor = true;

      extensions = [
        "biome"
        "git-firefly"
        "nix"
        "lua"
        "toml"
      ];

      userSettings =
        zedSettings
        // {
          buffer_font_family = "JetBrainsMono Nerd Font";
        };
    };
  }
