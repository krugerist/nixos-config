{pkgs, ...}: {
  home.packages = with pkgs; [
    # nix
    alejandra
    nixd

    # languages
    clang-tools
    rust-analyzer
    clang
    python3
    rustc
    cargo
    clippy
    bun

    # game
    godot-mono

    # tools
    biome
    opencode
    android-tools
  ];
}
