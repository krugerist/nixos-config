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
        # IPv4
        "1.1.1.1#cloudflare-dns.com"
        "1.0.0.1#cloudflare-dns.com"
        "9.9.9.9#dns.quad9.net"
        "149.112.112.112#dns.quad9.net"

        # IPv6
        "2606:4700:4700::1111#cloudflare-dns.com"
        "2606:4700:4700::1001#cloudflare-dns.com"
        "2620:fe::fe#dns.quad9.net"
        "2620:fe::9#dns.quad9.net"
      ];
      DNSOverTLS = "yes";
      DNSSEC = "allow-downgrade";
      Domains = ["~."];
      FallbackDNS = []; # Prevent bypass
      LLMNR = "false";
    };
  };
}
