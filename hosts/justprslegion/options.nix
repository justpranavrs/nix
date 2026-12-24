# Settings
{ config, pkgs, ... }:

{
  # PARTUUID of this system's windows boot partition.
  boot.windowsBootPartitionUUID = "4f5cc7a5-e823-4621-80d9-848f77b21ec6";

  network = {
    members = [ "justpranavrs" ];
    utils = {
      enable = true; # whether to enable network utilities

      packages = with pkgs; [
        libpcap # packet capture library
        bind.dnsutils # client side DNS utilities
        traceroute # track the route taken through the network
      ];

      systemPackages = {
        tcpdump = {
          # packet sniffer
          capabilities = [ "cap_net_raw" ];
        };
      };

      wireshark = {
        enable = true; # enable wireshark
      };
    };
  };

  # Retrieve the bus ids using "lshw"
  nvidia = {
    enableDynamicBoost = true; # enable nvidia-powerd
    enableFinegrainedPowerManagement = true; # enable power management for PRIME offload

    # bus ids to configure PRIME
    nvidiaBusId = "PCI:1:0:0";
    amdgpuBusId = "PCI:100:0:0";
  };

  ollama = {
    enable = true;

    models = [
      {
        name = "qwen3.5-default";
        base = "qwen3.5:9b";
        ctx = 32768;
        out = 8192;
      }
    ];
  };

  # swap is used in disk space when RAM is running low
  swapfile = {
    filename = "/swap/swapfile"; # destination of the swapfile.
    fileOffset = 2893056; # file offset in my current system.
    fileSize = 20 * 1024; # 20 GiB
    resumeDevice = "/dev/mapper/${config.storage.luksDevice}"; # the resume device for swap where file offset is taken
  };

  storage = {
    luksDevice = "crypted"; # crypted is the btrfs filesystem after decryption.
    tmpfs = {
      enable = true; # whether to mount /tmp on RAM
      size = "40%"; # /tmp can take upto 40% of RAM.
    };
  };

  theme = {
    colors = {
      # colors
      background = "08090d";
      foreground = "f2efe8";
      brightBackground = "30281d";
      brightForeground = "fff8eb";
      palette = "0f1118;ff806f;79d09e;efcb69;8bb4ed;d5a2e5;80d3da;f2efe8";
      brightPalette = "cac7c1;ff9c8d;99ddb5;f6dc8b;aac9f3;e4bbed;a2e1e5;fffdf8";
    };
  };
}
