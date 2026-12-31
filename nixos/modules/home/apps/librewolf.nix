{
  lib,
  system,
  pkgs,
  ...
}: let
  data = ../../../dots/config/librewolf;
  prefs = import (data + "/prefs.nix");
  extensions = import (data + "/extensions.nix");
  search = import (data + "/search.nix");
  ublock = import (data + "/extensions/ublock.nix");
in
  lib.mkIf system.librewolf {
    programs.librewolf = {
      enable = true;
      package = pkgs.librewolf-bin;

      profiles.default = {
        name = "default";
        isDefault = true;
        settings = prefs;
        extensions.settings = ublock;
      };

      policies = {
        ExtensionSettings = extensions;
        SearchEngines = search;
      };
    };
  }
