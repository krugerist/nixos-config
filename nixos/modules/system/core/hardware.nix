{
  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;
  zramSwap.enable = true;

  boot.initrd.availableKernelModules = ["usb_storage"];
}
