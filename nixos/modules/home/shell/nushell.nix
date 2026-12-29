{system, ...}: let
  dotfiles = toString system.dotfiles;
in {
  programs.nushell = {
    enable = true;
    settings.show_banner = false;

    shellAliases = {
      check = "nix flake check ${dotfiles}";
      flake-update = "nix flake update --flake ${dotfiles}";
      edit = "cd ${dotfiles}";

      home = "cd ~";
      cleartrash = "gio trash --empty";

      ll = "ls -la";
      la = "ls -a";

      restart = "sudo reboot";
      off = "sudo poweroff";

      rebuild = "nh os switch";
      upgrade = "nh os switch --update";
      rollback = "nh os rollback";
      gens = "nh os info";
      fclean = "nh clean all";
    };

    extraConfig = "fastfetch";
  };
}
