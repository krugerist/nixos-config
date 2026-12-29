{ ... }: {
  fileSystems."/nix".neededForBoot = true;

  disko.devices.disk.main = {
    type = "disk";

    content = {
      type = "gpt";
      partitions = {
        ESP = {
          label = "EFI";
          type = "EF00";
          size = "2G";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = ["umask=0077" "noatime"];
          };
        };

        root = {
          size = "100%";
          content = {
            type = "luks";
            name = "crypted";
            settings = {
              allowDiscards = true;
              bypassWorkqueues = true;
              crypttabExtraOpts = ["tpm2-device=auto"];
            };
            content = {
              type = "btrfs";
              extraArgs = ["-f"];
              subvolumes = {
                "/root" = {
                  mountpoint = "/";
                  mountOptions = ["noatime" "compress=zstd:1"];
                };
                "/nix" = {
                  mountpoint = "/nix";
                  mountOptions = ["noatime" "compress=zstd:1"];
                };
                "/home" = {
                  mountpoint = "/home";
                  mountOptions = ["noatime" "compress=zstd:1"];
                };
                "/persist" = {
                  mountpoint = "/persist";
                  mountOptions = ["noatime" "compress=zstd:1"];
                };
              };
            };
          };
        };
      };
    };
  };
}
