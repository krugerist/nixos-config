{pkgs, ...}: {
  home.packages = with pkgs; [
    xh
    croc
    wget
    yt-dlp

    ffmpeg
    audacity
    unzip
    zip

    gale
    mangohud
    prismlauncher

    libreoffice
    papers

    file
    jaq
    tldr
    pinentry-gnome3
    steamguard-cli
  ];
}
