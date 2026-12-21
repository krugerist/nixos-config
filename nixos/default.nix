{
  config,
  lib,
  pkgs,
  stateVersion,
  ...
}: {
  imports = [./options.nix] ++ lib.filesystem.listFilesRecursive ./modules/system;

  config.home-manager.users = lib.genAttrs config.system.allUsers (_: {
    home = {
      inherit stateVersion;
      packages = config.system.userPackages pkgs;
    };
    imports = lib.filesystem.listFilesRecursive ./modules/home;
  });
}
