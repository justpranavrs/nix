# Network
{
  hostname,
  config,
  lib,
  pkgs,
  ...
}:

let
  DNSServers = [
    # Cloudflare
    "1.1.1.1"
    "1.0.0.1"

    # Google
    "8.8.8.8"
    "8.8.4.4"
  ];
in
{
  # Configure network connections interactively with nmcli or nmtui.
  networking = {
    hostName = hostname; # Define your hostname.
    networkmanager = {
      enable = lib.mkDefault true;
      # systemd-resolved, a service that handles DNS effectively with features like caching, DNSSEC and encryption.
      dns = lib.mkDefault "systemd-resolved";
      # default set to "internal", but can be set to "dhcpcd".
      dhcp = lib.mkDefault "internal"; # have to try "dhcpcd" later, because it can be extensively configured.

      wifi = {
        macAddress = lib.mkDefault "stable-ssid"; # generate a stable MAC address based on Wi-Fi network.
        powersave = true; # enable wifi power-saving, enabling to sleep longer or communicate less.
        scanRandMacAddress = true; # send a random MAC address while scanning.
      };
    };
    # DHCP is enabled by default.

    # nftables is the newer packet filtering and firewall backend, which combines iptables, ip6tables, arptables, ebtables.
    # It has cleaner rules and better at scale. But it brings in problems with apps that use iptables, because this NixOS option,
    # disables iptables completely.
    nftables.enable = lib.mkDefault true;

    # networking.firewall is enabled on nixos by default and the backend is automatically set by NixOS to 'nftables'.
  };

  # systemd-resolved
  services.resolved = {
    enable = lib.mkDefault true;
    settings.Resolve = {
      # adds cryptographic signatures in records allowing resolvers to check if it is authentic.
      # allow-downgrade tries for DNSSEC records, but older servers may not support DNSSEC like university servers.
      DNSSEC = lib.mkDefault "allow-downgrade";

      # DNSoverTLS sends encrypted requests to the DNS server. "opportunistic" mode allows to try for an encrypted
      # connection but fallback to regular unencrypted connection for the server. This is to support older servers.
      DNSOverTLS = lib.mkDefault "opportunistic";

      # Catches all domains, recommended according to resolved.conf Docs.
      Domains = [ "~." ];

      # DNS settings in systemd-resolved, sends requests in parallel, both from DHCP and global nameservers.
      # Meanwhile Fallback DNS prefers DHCP over global nameservers.
      # Fallback DNS servers if DHCP doesn't provide any servers.
      FallbackDNS = lib.mkDefault DNSServers;
    };
  };

  # wireshark-cli
  programs.wireshark = {
    enable = config.wireshark.enable;
    package = pkgs.wireshark-cli; # wireshark-cli without the GUI
    dumpcap.enable = lib.mkDefault true;
  };

  environment.systemPackages =
    with pkgs;
    lib.optionals config.wireshark.enable [
      termshark # tui for wireshark
    ];
}
