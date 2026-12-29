{config, ...}: let
  flathub = {
    name = "flathub";
    location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
  };
in {
  services.flatpak = {
    enable = true;
    packages = config.system.flatpaks;
    remotes = [flathub];

    # nix owns the list
    uninstallUnmanaged = true;

    update.auto = {
      enable = true;
      onCalendar = "daily";
    };
  };

  # wait for the preserved dir before touching flatpak state
  systemd.services."flatpak-managed-install" = {
    after = ["var-lib-flatpak.mount"];
    requires = ["var-lib-flatpak.mount"];
  };
}
