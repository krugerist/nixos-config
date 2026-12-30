{pkgs, ...}: {
  home.packages = with pkgs; [
    alejandra
    nixd

    clang-tools
    rust-analyzer
    clang
    python3
    rustc
    cargo
    clippy
    bun

    godot-mono

    biome
    android-tools
  ];
}
