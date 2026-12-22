{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.nushell.enable = true;
  environment.shells = [pkgs.nushell];

  users.users = lib.genAttrs config.system.allUsers (username: {
    isNormalUser = true;
    description = username;
    shell = pkgs.nushell;
    extraGroups =
      ["networkmanager" "tss" "gamemode"]
      ++ lib.optional (builtins.elem username config.system.admin) "wheel";
  });
}
