# Swap
{
  swapDevices = [
    {
      device = "/swap/swapfile"; # /swap is a btrfs subvolume
      size = 20 * 1024; # 20 GiB
      discardPolicy = "once"; # SWAP_FLAG_DISCARD_ONCE
    }
  ];

  # Zswap
  boot.zswap = {
    enable = true;
    maxPoolPercent = 30;
  };

  # Hibernation
  boot.resumeDevice = "/dev/mapper/crypted";
  boot.kernelParams = [ "resume_offset=2893056" ];
}
