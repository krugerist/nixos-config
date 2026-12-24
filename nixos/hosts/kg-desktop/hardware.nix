{
  hardware.cpu.amd.updateMicrocode = true;
  hardware.amdgpu.overdrive.enable = true;

  services.lact.enable = true;

  boot.initrd.kernelModules = ["amdgpu"];
  boot.kernelModules = ["kvm-amd"];
  boot.kernelParams = ["amd_pstate=active"];
}
