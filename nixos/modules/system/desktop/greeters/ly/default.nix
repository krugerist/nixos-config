{...}: {
  services.displayManager.ly = {
    enable = true;
    x11Support = false;
    settings = {
      animation = "doom";
      clock = "%H:%M";
      bigclock = "en";
      numlock = true;
      ly_log = "/dev/null";
    };
  };
}
