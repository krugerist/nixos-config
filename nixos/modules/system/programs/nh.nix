{config, ...}: {
  programs.nh = {
    enable = true;
    flake = config.system.dotfiles;

    clean = {
      enable = true;
      extraArgs = "--keep-since 14d";
    };
  };
}
