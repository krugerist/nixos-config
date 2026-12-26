{
  lib,
  osConfig,
  pkgs,
  ...
}:
lib.mkIf osConfig.system.mpv {
  programs.mpv = {
    enable = true;

    # wayland
    config = {
      vo = "gpu-next";
      gpu-context = "wayland";
      hwdec = "auto";
      osc = false;
      osd-bar = false;
    };

    defaultProfiles = ["high-quality"];

    scripts = with pkgs; [
      mpvScripts.mpv-osc-modern
      mpvScripts.thumbfast
    ];
  };
}
