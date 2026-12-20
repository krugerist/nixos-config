{
  lib,
  inputs,
  osConfig,
  pkgs,
  ...
}:
lib.isEnabled osConfig "kopuz" {
  home.packages = [
    inputs.kopuz.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
