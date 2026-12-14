# Settings
{
  boot = {
    # PARTUUID of this system's windows boot partition.
    windowsBootPartitionUUID = "4f5cc7a5-e823-4621-80d9-848f77b21ec6";

    # whether to mount /tmp on RAM
    tmpfs = {
      enable = true;
      size = "40%"; # /tmp can take upto 40% of RAM.
    };
  };

  # Retrieve the bus ids using "lshw"
  nvidia = {
    nvidiaBusId = "PCI:1:0:0";
    amdgpuBusId = "PCI:100:0:0";
  };

  # swap is used in disk space when RAM is running low
  swap = {
    filename = "/swap/swapfile"; # destination of the swapfile.
    fileOffset = "2893056"; # file offset in my current system.
    fileSize = 20 * 1024; # 20 GiB
    resumeDevice = "/dev/mapper/crypted"; # crypted is the btrfs filesystem after decryption.
  };

  theme = {
    # colors
    colors = {
      background = "08090d";
      foreground = "f2efe8";
      brightBackground = "30281d";
      brightForeground = "fff8eb";
      palette = "b7b5b0;ff806f;79d09e;efcb69;8bb4ed;d5a2e5;80d3da;f2efe8";
      brightPalette = "cac7c1;ff9c8d;99ddb5;f6dc8b;aac9f3;e4bbed;a2e1e5;fffdf8";
    };
  };
}
