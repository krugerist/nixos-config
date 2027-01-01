{
  lib,
  pkgs,
  ...
}: {
  boot = {
    kernelPackages = lib.mkDefault pkgs.linuxPackages_7_3;
    kernelModules = ["tcp_bbr"];
    kernel.sysctl = {
      # network
      "net.core.default_qdisc" = "fq";
      "net.ipv4.tcp_congestion_control" = "bbr";
      "net.ipv4.tcp_fastopen" = 3;
      "net.ipv4.tcp_mtu_probing" = 1;
      "net.ipv6.conf.all.forwarding" = 1;

      # memory
      "vm.swappiness" = 100;
      "vm.page-cluster" = 0;
      "vm.dirty_ratio" = 10;
      "vm.dirty_background_ratio" = 5;
      "vm.vfs_cache_pressure" = 50;
    };

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      configurationLimit = 4;
      autoGenerateKeys.enable = true;
      autoEnrollKeys = {
        enable = true;
        includeMicrosoftKeys = false;
        allowBrickingMyMachine = true;
      };

      measuredBoot = {
        enable = true;
        pcrs = [
          0
          7
        ];
      };
    };
  };

  environment.systemPackages = [pkgs.sbctl];
}
