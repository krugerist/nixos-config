{
  disko.devices.disk.main.device = "/dev/disk/by-id/nvme-SAMSUNG_MZVLB256HAHQ-000L7_S41GNX0K900381";

  hardware.cpu.amd.updateMicrocode = true;
  hardware.amdgpu.overdrive.enable = true;

  services.lact.enable = true;

  boot.initrd.kernelModules = ["amdgpu"];
  boot.kernelModules = ["kvm-amd"];
}
