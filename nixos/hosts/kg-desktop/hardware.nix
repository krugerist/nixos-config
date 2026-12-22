{
  hardware.graphics.enable = true;
  hardware.cpu.amd.updateMicrocode = true;
  hardware.amdgpu.overdrive.enable = true;

  boot.initrd.availableKernelModules = ["usb_storage"];
  boot.initrd.kernelModules = ["amdgpu"];
  boot.kernelModules = ["kvm-amd"];
  boot.kernelParams = ["amd_pstate=active"];
}
