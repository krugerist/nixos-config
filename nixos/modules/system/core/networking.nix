{
  networking.nftables.enable = true;

  networking.networkmanager = {
    enable = true;
    wifi.macAddress = "random";
    dns = "systemd-resolved";
  };

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNS = [
        "1.1.1.1#cloudflare-dns.com"
        "1.0.0.1#cloudflare-dns.com"
        "9.9.9.9#dns.quad9.net"
        "149.112.112.112#dns.quad9.net"
      ];
      DNSOverTLS = "yes";
      DNSSEC = "allow-downgrade";
      Domains = ["~."];
      FallbackDNS = [];
      LLMNR = "false";
    };
  };
}
