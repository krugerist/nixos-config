{stateVersion, ...}: {
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      trusted-users = [
        "root"
        "@wheel"
      ];

      abort-on-warn = true;
      auto-optimise-store = true;

      # how much work at once and how many cores each gets
      max-jobs = "auto";
      cores = 2;

      # cache
      keep-outputs = true;
      keep-derivations = true;
      fallback = true;
      connect-timeout = 5;

      extra-substituters = [
        "https://nyx-cache.chaotic.cx/"
        "https://nix-community.cachix.org"
        "https://kopuz.cachix.org"
      ];

      extra-trusted-public-keys = [
        "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "kopuz.cachix.org-1:J2X3AnAYhKTJW5S3aCLoA1ckonQXVNZMQvhZA0YAufw="
      ];
    };

    channel.enable = false;
    optimise.automatic = true;
  };

  nixpkgs.config = {
    allowUnfree = true;
  };

  system.stateVersion = stateVersion;
}
