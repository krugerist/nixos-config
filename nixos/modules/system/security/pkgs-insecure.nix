{config, ...}: {
  warnings = map (pkg: "!!! Insecure package permitted: ${pkg}") (
    config.nixpkgs.config.permittedInsecurePackages or []
  );
}
