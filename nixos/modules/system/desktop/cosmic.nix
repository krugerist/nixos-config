{pkgs, ...}: {
  services = {
    displayManager.cosmic-greeter.enable = true;
    desktopManager.cosmic.enable = true;

    # rbw has its own ssh agent
    gnome.gcr-ssh-agent.enable = false;
  };

  # stuff nobody uses
  environment.cosmic.excludePackages = with pkgs; [
    cosmic-store
    cosmic-edit
    cosmic-reader
    cosmic-player
    cosmic-term
  ];
}
