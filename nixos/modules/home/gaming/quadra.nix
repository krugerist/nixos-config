{
  lib,
  inputs,
  osConfig,
  pkgs,
  ...
}:
lib.mkIf osConfig.system.quadra {
  home.packages = [
    inputs.quadra.packages.${pkgs.stdenv.hostPlatform.system}.quadra
  ];
}
