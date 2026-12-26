{stateVersion, ...}: {
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      abort-on-warn = true;
      auto-optimise-store = true;

      trusted-users = [
        "root"
        "@wheel"
      ];

      # limits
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
      ];

      extra-trusted-public-keys = [
        "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };

    # store
    optimise.automatic = true;
    channel.enable = false;
  };

  nixpkgs.config = {
    allowUnfree = true;
  };

  system.stateVersion = stateVersion;
}
