{
  disko.devices.disk.main.device = "/dev/disk/by-id/nvme-CUSU_CV3500Q_512GB_70QL8A4Z25I2X0FZKJ3N";

  hardware.cpu.amd.updateMicrocode = true;
  hardware.amdgpu.overdrive.enable = true;

  services.lact.enable = true;

  boot.initrd.kernelModules = ["amdgpu"];
  boot.kernelModules = ["kvm-amd"];
  boot.kernelParams = ["amd_pstate=active"];
}
