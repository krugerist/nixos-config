{osConfig, ...}: let
  dotfiles = toString osConfig.system.dotfiles;
in {
  programs.nushell = {
    enable = true;
    settings.show_banner = false;

    extraConfig = ''
      fastfetch

      alias "check" = nix flake check ${dotfiles}
      alias "update" = nix flake update --flake ${dotfiles}
      alias "edit" = cd ${dotfiles}

      alias "home" = cd ~
      alias "cleartrash" = gio trash --empty

      alias "ll" = ls -la
      alias "la" = ls -a

      alias "restart" = sudo reboot
      alias "off" = sudo poweroff

      alias "rebuild" = nh os switch
      alias "upgrade" = nh os switch --update
      alias "rollback" = nh os rollback
      alias "gens" = nh os info
    '';
  };
}
