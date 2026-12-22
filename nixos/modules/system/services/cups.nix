{...}: {
  services.printing = {
    enable = true;
    browsing = true;
    defaultShared = true;
    openFirewall = false;
  };
}
