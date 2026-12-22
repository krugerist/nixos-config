{pkgs, ...}: {
  security.apparmor = {
    enable = true;
    killUnconfinedConfinables = true;
    packages = [pkgs.firejail];
    policies.firejail-default.path = "${pkgs.firejail}/etc/apparmor.d/firejail-default";
  };
}
