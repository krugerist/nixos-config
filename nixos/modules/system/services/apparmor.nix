{lib, pkgs, ...}: let
  firejailProfile = lib.replaceStrings
    ["#include <local/firejail-default>"]
    ["#include <local/firejail-default>\n/nix/store/** ix,"]
    (builtins.readFile "${pkgs.firejail}/etc/apparmor.d/firejail-default");
in {
  security.apparmor = {
    enable = true;
    killUnconfinedConfinables = true;
    packages = [pkgs.firejail];
    policies.firejail-default.profile = firejailProfile;
  };
}
