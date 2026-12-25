{stateVersion, ...}: {
  nixpkgs.config.allowUnfree = true;

  nix = {
    channel.enable = false;
    optimise.automatic = true;

    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      extra-substituters = [
        "https://nyx-cache.chaotic.cx/"
        "https://nix-community.cachix.org"
        "https://kopuz.cachix.org"
      ];

      auto-optimise-store = true;

      extra-trusted-public-keys = [
        "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "kopuz.cachix.org-1:J2X3AnAYhKTJW5S3aCLoA1ckonQXVNZMQvhZA0YAufw="
      ];
    };
  };

  programs.nix-ld.enable = true;
  documentation.nixos.enable = false;
  system.stateVersion = stateVersion;
}
