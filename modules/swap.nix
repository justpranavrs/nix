# Swap
let
  swapFileOffset = "2893056"; # file offset in my current system.
  swapFileSize = 20 * 1024; # 20 GiB
in
{
  swapDevices = [
    {
      device = "/swap/swapfile"; # /swap is a btrfs subvolume
      size = swapFileSize;
      discardPolicy = "once"; # SWAP_FLAG_DISCARD_ONCE
    }
  ];

  # zswap allows the RAM to be used as swap memory by compression with zstd.
  # Default threshold is 90% of RAM and maximum allocated swap memory in RAM is 30% with compression.
  # It differs from zram, which keeps its older pages in memory and newer pages in disk allocated swap.
  boot.zswap = {
    enable = true;
    maxPoolPercent = 30;
  };

  # Hibernation
  boot.resumeDevice = "/dev/mapper/crypted"; # crypted is the btrfs filesystem after decryption.
  boot.kernelParams = [ "resume_offset=${swapFileOffset}" ];

  powerManagement.enable = true; # support for suspend-to-RAM.
}
