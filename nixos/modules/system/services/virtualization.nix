{
  config,
  lib,
  ...
}: {
  virtualisation = {
    podman = {
      enable = true;
      autoPrune.enable = true;
      dockerCompat = true;
    };
    libvirtd = {
      enable = true;
      onBoot = "ignore";
    };
  };

  programs.virt-manager.enable = true;

  users.users = lib.genAttrs config.system.admin (_: {
    extraGroups = ["libvirtd"];
  });
}
