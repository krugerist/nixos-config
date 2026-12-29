{
  config,
  lib,
  osConfig,
  ...
}: let
  zedSettings = builtins.fromJSON (builtins.readFile ../../../dots/config/zed/settings.json);
in
  lib.mkIf osConfig.system.zed {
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
          buffer_font_family = config.userTheme.monoFont;
        };
    };
  }
