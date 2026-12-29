{config, ...}: {
  services.flatpak = {
    enable = true;
    packages = config.system.flatpaks;
    remotes = config.system.flatpakRemotes;

    # nix owns the list
    uninstallUnmanaged = true;

    update.auto = {
      enable = true;
      onCalendar = "daily";
    };
  };
}
