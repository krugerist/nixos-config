{pkgs, ...}: {
  home.packages = with pkgs; [
    # network
    xh
    croc
    wget
    yt-dlp

    # media
    ffmpeg
    unzip
    zip

    # utils
    file
    jaq
    tldr
    pinentry-gnome3
  ];
}
