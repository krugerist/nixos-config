{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.fish.enable = true;

  users.users = lib.genAttrs config.system.users (username: {
    isNormalUser = true;
    description = username;
    shell = pkgs.fish;
    extraGroups =
      ["networkmanager" "tss" "gamemode"]
      ++ lib.optional (builtins.elem username config.system.admin) "wheel";
  });
}
