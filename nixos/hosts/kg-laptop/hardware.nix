{pkgs, ...}: {
  disko.devices.disk.main.device = "/dev/disk/by-id/nvme-BC501_NVMe_SK_hynix_256GB_CD98N625513108P6K";

  hardware.cpu.intel.updateMicrocode = true;

  services.thermald.enable = true;

  # intel inside
  hardware.graphics = {
    extraPackages = with pkgs; [
      intel-media-driver
      libvdpau-va-gl
    ];
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
    VDPAU_DRIVER = "va_gl";
  };

  # 580 nvidia doesn't build on latest, so lts
  boot.kernelPackages = pkgs.linuxPackages_6_12;

  boot.initrd.kernelModules = ["i915"];
  boot.kernelModules = ["kvm-intel"];
  boot.kernelParams = [
    "i915.enable_psr=0"
    "i915.enable_fbc=1"
  ];

  # 930mx, may it rest in peace
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    branch = "legacy_580";
    open = false;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };

      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
}
