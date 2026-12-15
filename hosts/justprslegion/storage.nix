# Storage
{ config, lib, ... }:

{
  # btrfs filesystems actually mounts subvolumes as metadata in the filesystem on disk.
  # hardware-configuration.nix which is queried by the system, can only identify the subvolumes but not the options.
  # The options on the subvolumes are never stored on disk as metadata and are therefore not persistent rather
  # they are set by the system. NixOS when it rebuilds the systems, sees these options and applies to the
  # btrfs filesystem for that boot.
  # btrfs filesystem can have only one compression algorithm per filesystem, so setting docker to "compress=zstd:1"
  # was not possible.
  fileSystems."/".options = [
    "compress=zstd:3" # default compress setting for zstd is 3 levels.
    "noatime" # don't update the file "last accessed" setting unless file is written.
    # the above option with TRIM enabled reduces disk writes to improve performance.
  ];
  fileSystems."/home".options = [
    "compress=zstd:3"
    "noatime"
  ];
  fileSystems."/nix".options = [
    "compress=zstd:3"
    "noatime"
  ];
  fileSystems."/var/log".options = [
    "compress=zstd:3"
    "noatime"
  ];
  fileSystems."/var/lib/docker".options = [
    "compress=zstd:3"
    "noatime"
  ];

  # Enable scrub for btrfs which handles integrity of data in blocks with checksums.
  services.btrfs.autoScrub = {
    enable = lib.mkDefault true;
    interval = "monthly"; # monthly check
    fileSystems = [ "/" ];

    # fsck is default enabled in btrfs from filesystems.<name> and scrub verifies integrity.
  };

  # TRIM is a feature on SSD which periodically discards unused blocks on supported SSDs to maintain performace.
  # It reduces SSD write amplification and can help increase the lifetime of SSD. It is enabled by default on NixOS.
  # fstrim asks a mounted filesystem which blocks are unused and sends discard requests to the SSD.
  services.fstrim = {
    enable = lib.mkDefault true;
    interval = "weekly"; # how often fstrim runs
  };

  # But the device is LUKS encrypted in this host by "dm-crypt" which is the kernel module responsible for the encryption.
  # This means fstrim requests are blocked by default because the blocks are encrypted by "dm-crypt".
  # To enable these requests, we add the "--allow-discards" setting to the encrypted device which
  # allows it to accept these discard requests. Discards helps identify unused blocks
  # which can can be used to track the storage pattern on the device. So TRIM on LUKS comes with a cost.
  boot.initrd.luks.devices.${config.storage.luksDevice}.allowDiscards = lib.mkDefault true;

  # beesd is a background deduplication daemon for btrfs. It scans btrfs for identical blocks or partially
  # identical blocks and dedup them. It has a cost of more expensive disk operations and CPU usage and slower
  # to modify data. So it is not considered for this host.
}
