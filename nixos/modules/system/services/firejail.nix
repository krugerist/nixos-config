{
  lib,
  pkgs,
  ...
}: let
  profile = name: "${pkgs.firejail}/etc/firejail/${name}.profile";
in {
  programs.firejail = {
    enable = true;

    wrappedBinaries = {
      librewolf = {
        executable = lib.getExe pkgs.librewolf;
        profile = profile "librewolf";
      };

      mpv = {
        executable = lib.getExe pkgs.mpv;
        profile = profile "mpv";
      };

      obs = {
        executable = lib.getExe pkgs.obs-studio;
        profile = profile "obs";
      };

      steam = {
        executable = lib.getExe pkgs.steam;
        profile = profile "steam";
        extraArgs = ["--ignore=private-etc"];
      };

      prismlauncher = {
        executable = lib.getExe pkgs.prismlauncher;
        profile = profile "prismlauncher";
      };

      audacity = {
        executable = lib.getExe pkgs.audacity;
        profile = profile "audacity";
      };

      libreoffice = {
        executable = lib.getExe pkgs.libreoffice;
        profile = profile "libreoffice";
      };
    };
  };
}
