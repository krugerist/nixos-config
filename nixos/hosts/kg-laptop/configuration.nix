{
  system = {
    users = ["kg"];
    admin = ["kg"];

    locale = "en_US.UTF-8";
    timezone = "Europe/Vienna";
    dotfiles = "/home/kg/nixos-config";

    librewolf = true;
    discord = true;
    pearDesktop = true;
    mpv = true;
    obs = true;
    gsr = true;
    zed = true;

    bluetooth = true;
    printing = true;

    userPackages = pkgs:
      with pkgs; [
        libreoffice
        papers
      ];
  };

  security = {
    firewall = true;
    sshd = true;
  };

  git = {
    branch = "main";
    email = "161503241+krugerist@users.noreply.github.com";
    key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBcpyUZp7xVBVdMAF7CR71vaxpNSuQ9Xusgc8LXGFjIk";
    username = "krugerist";
    hosts = [
      "codeberg.org"
      "github.com"
      "gitlab.com"
    ];
  };
}
