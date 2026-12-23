# Hosts

## justprslegion (Legion 5 15AHP10)

- **CPU**: AMD Ryzen 7 260
- **iGPU**: AMD Radeon 780M Graphics
- **dGPU**: NVIDIA GeForce RTX 5060 Max-Q
- **OS**: NixOS 26.11 (Zokor)
- **Filesystem**: Btrfs with `LUKS` encryption

- This host allows proprietary software by setting unfree in `nixpkgs`. It has basic system environment packages being `git`, `vim` and `wget`.
- It enables two experimental features: `nix-command` and `flakes`.
- This host's NixOS initial version was `26.11 (Zokor)`

### Storage

- It has six btrfs subvolumes each with compression enabled with algorithm zstd at level 3. It also has `noatime` enabled which only modifies file's metadata at writes and not reads. Btrfs can only have one compression algorithm enabled for its entire filesystem, so a different subvolume cannot have a different algorithm or a different level of compression with zstd.
- Btrfs stores its subvolumes in its filesystem metadata, but the options are not stored persistent in the disk. So the options have to be declared in [`configuration.nix`](hosts/justprslegion/default.nix) rather than [`hardware-configuration.nix`](hosts/justprslegion/hardware-configuration.nix) because nix doesn't recognize `compression` and `noatime` options.
- `fsck` is enabled by default and it examines and verifies filesystem's structure. Btrfs has `scrub` which reads every block and verifies its checksum. It is enabled monthly.
- `TRIM` is a feature on SSD that helps discard unused blocks which improves write amplification and can prolong SSD lifetime. So `fstrim`, a service which sends discard requests `weekly` is enabled. But since `LUKS` encryption is enabled, the `--allow-discard` flag is enabled for the device so that fstrim's requests are not blocked by `dm-crypt`, the kernel module responsible for encryption. This cannot be enabled if the setup includes `dm-crypt` stacked with `dm-integrity`.
