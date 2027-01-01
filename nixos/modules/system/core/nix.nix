{stateVersion, ...}: {
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      abort-on-warn = true;

      trusted-users = [
        "root"
        "@wheel"
      ];

      max-jobs = "auto";
      cores = 2;

      keep-outputs = true;
      fallback = true;

      extra-substituters = [
        "https://nyx-cache.chaotic.cx/"
        "https://nix-community.cachix.org"
        "https://github.com/4evy/nixcord/releases/download/nix-cache"
      ];

      extra-trusted-public-keys = [
        "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "nixcord-1:2M3lfHjqW+WLhAko6Gf36XPixO4BkMf/4cyytAHnIgA="
      ];
    };

    optimise.automatic = true;
    channel.enable = false;
  };

  nixpkgs.config = {
    allowUnfree = true;
  };

  system.stateVersion = stateVersion;
}
