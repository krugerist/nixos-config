{config, ...}: {
  services.flatpak = {
    enable = true;
    packages = config.system.flatpaks;

    # nix owns the list
    uninstallUnmanaged = true;

    update.auto = {
      enable = true;
      onCalendar = "daily";
    };

    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];
  };
}
