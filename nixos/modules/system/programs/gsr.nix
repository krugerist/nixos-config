{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.system.gsr {
    programs.gpu-screen-recorder = {
      enable = true;
      ui.enable = true;
    };
  };
}
