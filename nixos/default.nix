{
  config,
  lib,
  stateVersion,
  ...
}: {
  imports = [./options.nix] ++ lib.filesystem.listFilesRecursive ./modules/system;

  config = {
    home-manager.extraSpecialArgs = {
      inherit (config) system git;
    };

    home-manager.users = lib.genAttrs config.system.users (_: {
      home = {
        inherit stateVersion;
      };
      imports = lib.filesystem.listFilesRecursive ./modules/home;
    });
  };
}
