{pkgs, ...}: {
  home.packages = with pkgs; [
    # network
    xh
    croc
    wget
    yt-dlp

    # media
    ffmpeg
    audacity
    unzip
    zip

    # gaming
    gale
    mangohud
    prismlauncher

    # office
    libreoffice
    papers

    # utils
    file
    jaq
    tldr
    pinentry-gnome3
    steamguard-cli
  ];
}
