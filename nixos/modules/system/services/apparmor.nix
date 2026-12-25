{ pkgs, ... }: {
  security.apparmor = {
    enable = true;
    killUnconfinedConfinables = true;
    packages = [ pkgs.firejail ];
    # exclude
    policies.firejail-default.path =
      "${pkgs.firejail}/etc/apparmor.d/firejail-default";
    includes."local/firejail-default" = ''
      /nix/store/** ix,
    '';
  };
}
