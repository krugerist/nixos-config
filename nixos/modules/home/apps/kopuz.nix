{
  lib,
  inputs,
  osConfig,
  pkgs,
  ...
}:
lib.mkIf osConfig.system.kopuz {
  home.packages = [
    inputs.kopuz.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
