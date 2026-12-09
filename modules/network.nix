# Network
{ hostname, ... }:

{
  # Configure network connections interactively with nmcli or nmtui.
  networking = {
    hostName = hostname; # Define your hostname.
    networkmanager = {
      enable = true;
      # systemd-resolved, a service that handles DNS effectively with features like caching, DNSSEC and encryption.
      dns = "systemd-resolved";
      # default set to "internal", but can be set to "dhcpcd".
      dhcp = "internal"; # have to try "dhcpcd" later, because it can be extensively configured.

      wifi = {
        macAddress = "stable-ssid"; # generate a stable MAC address based on Wi-Fi network.
        powersave = true; # enable wifi power-saving, enabling to sleep longer or communicate less.
        scanRandMacAddress = true; # send a random MAC address while scanning.
      };
    };

    # DHCP is enabled by default.

    # List of DNS nameservers.
    nameservers = [
      # Cloudflare
      "1.1.1.1"
      "1.0.0.1"

      # Google
      "8.8.8.8"
      "8.8.4.4"
    ];
  };

  # systemd-resolved
  services.resolved = {
    enable = true;
    settings.Resolve = {
      # adds cryptographic signatures in records allowing resolvers to check if it is authentic.
      # allow-downgrade tries for DNSSEC records, but older servers may not support DNSSEC like university servers.
      DNSSEC = "allow-downgrade";

      # DNSoverTLS sends encrypted requests to the DNS server. "opportunistic" mode allows to try for an encrypted
      # connection but fallback to regular unencrypted connection for the server. This is to support older servers.
      DNSOverTLS = "opportunistic";

      # Catches all domains.
      Domains = [ "~." ];
    };
  };
}
