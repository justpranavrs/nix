# nix

:snowflake: NixOS Configuration :snowflake:

<a href="https://nixos.org/">
    <img src="https://img.shields.io/badge/NixOS-26.11-ffca72.svg?style=for-the-badge&logo=nixos&logoColor=ffca72&labelColor=08090d" alt="NixOS 26.11">
</a>

## Installation

- To install and configure this repository. Start by cloning the repository.

```bash
git clone https://github.com/justpranavrs/nix.git
```

- Set the flake directory in `flake.root` in [flake.nix](./flake.nix).

```nix
# details about the nix flake.
flake = {
    root = "/home/justpranavrs/nix"; # modify the flake directory to the absolute path location in the system.

};
```

> A host needs to import the necessary [modules](./modules) it requires.
> The host would also need to set its [options](./options/default.nix).
> The entrypoint file should be saved at `hosts/<hostname>/default.nix`.
> The host should then be declared in `flake.nix`.

> A user would need to set the [options](./users/options.nix) for the nix home manager.
> The entrypoint for the home manager should be saved at `users/<username>/home/default.nix`.
> The user should then be added in `flake.nix` as `hostModules` in the desired host.

## Hosts

### justprslegion (Legion 5 15AHP10)

- **CPU**: AMD Ryzen 7 260
- **iGPU**: AMD Radeon 780M Graphics
- **dGPU**: NVIDIA GeForce RTX 5060 Max-Q
- **OS**: NixOS 26.11 (Zokor)
- **Filesystem**: Btrfs with `LUKS` encryption

- This host allows proprietary software by setting unfree in `nixpkgs`. It has basic system environment packages being `git`, `vim` and `wget`.
- It enables two experimental features: `nix-command` and `flakes`.
- This host's NixOS initial version was `26.11 (Zokor)`

#### Storage

- It has six btrfs subvolumes each with compression enabled with algorithm zstd at level 3. It also has `noatime` enabled which only modifies file's metadata at writes and not reads. Btrfs can only have one compression algorithm enabled for its entire filesystem, so a different subvolume cannot have a different algorithm or a different level of compression with zstd.
- Btrfs stores its subvolumes in its filesystem metadata, but the options are not stored persistent in the disk. So the options have to be declared in [`configuration.nix`](hosts/justprslegion/default.nix) rather than [`hardware-configuration.nix`](hosts/justprslegion/hardware-configuration.nix) because nix doesn't recognize `compression` and `noatime` options.
- `fsck` is enabled by default and it examines and verifies filesystem's structure. Btrfs has `scrub` which reads every block and verifies its checksum. It is enabled monthly.
- `TRIM` is a feature on SSD that helps discard unused blocks which improves write amplification and can prolong SSD lifetime. So `fstrim`, a service which sends discard requests `weekly` is enabled. But since `LUKS` encryption is enabled, the `--allow-discard` flag is enabled for the device so that fstrim's requests are not blocked by `dm-crypt`, the kernel module responsible for encryption. This cannot be enabled if the setup includes `dm-crypt` stacked with `dm-integrity`.

## Users

### justpranavrs

**Groups**: `wheel`, `networkmanager`, `docker` and `audio`.

- It is a account for a human, so `isNormalUser` is set to true.
- `Nix Home Manager` is used for user-wide configurations.
  - bat
  - docker
    - lazydocker
  - fastfetch
  - firefox
  - fuzzel
  - git
    - gh
    - git
    - lazygit
  - neovim
  - niri
  - opencode
  - quickshell
  - terminal
    - ghostty
    - kitty
  - termshark
  - xkb
  - yazi
  - zsh

> Initially, it was not used to replicate it across other distros, but soon realisation hit that some variables were shared across them.
> A hybrid approach is taken currently. Some of the configurations still remain as native dotfiles.

- A separate [`dotfiles`](https://github.com/justpranavrs/dotfiles) repository is maintained. It is to reproduce configurations across other Linux Distributions without the NixOS Home Manager.

## Modules

### audio

- `Pipewire` with `ALSA` support and `PulseAudio` backward compatibility.
  - Pipewire works like a graph where it has a list of `nodes` with `links` which enables to connect different sessions managed by `wireplumber`. A `sink` is an output, for example speakers whereas `source` is an input device like microphone. A `stream` is also a node, which is like a video playing on an application or a audio playing in another application each produces its own stream.
  - ALSA is a kernel level architecture which manages a ring buffer and talks to the sound card directly. Pipewire talks to ALSA rather than to the sound card directly. Without Pipewire or any userspace programs, every app should directly talk to ALSA, which would mean mixing and managing audio across multiple apps have to be managed by the app and all apps have to talk at the same rate.
- `rtkit` is enabled for `Realtime Scheduling` which enables priority for user processes.
- `Wireplumber` is used to manage sessions with Pipewire which allows per-application routing and persistent audio states and `playerctl` is used for controlling media libraries that implement `MPRIS`. `MPRIS` is a DBus interface which supports basic control over playback of media players.
- `wiremix` for TUI

### bluetooth

- Enables `Bluetooth` which operates on `bluez` with `experimental` features on which brings in support for the new Bluetooth `LE Audio`.
- Includes `bluetui` a TUI manager for `Bluetooth` which speaks to `bluetoothd` directly. Alternatively `bluetoothctl` can be used, which is a native CLI option to manage bluetooth.
- `mpris-proxy` allows to control playback from bluetooth devices. A systemd service is initiated on the user account which is enabled after `network` and `sound` services are started and starts running automatically when user session starts.

### boot

- `Limine` bootloader is used and styled. An Extra windows entry is added to boot into `Windows 11` from the Limine bootloader.
- It holds upto 16 maximum generations before it discards the older ones and it enables editor, from which a limine entry can be edited if a mistake has been made in the entry. It is recommended to have it enabled during debugging.
- `Plymouth` is added to give a splash screen and a cleaner UI during boot.
- `/tmp` is mounted on RAM with a given maximum space (40% as default) and is cleared on boot.
- Kernel parameters are set here on boot. `nvidia_drm.modeset=1` enables modesetting by NVIDIA dGPU. `amd_pstate=active` allows hardware to decide the CPU cycle rate. `splash` is for plymouth and `quiet` does not bundle the boot with logs.

### desktop

- Enables `Niri`, which is a scrolling wayland compositor.
- `brightnessctl` is added which allows to read and control system display brightness.
- Enables `fontconfig` which allows user programs to list and access fonts.
- Adds `AnnotationM Nerd Font Mono` system-wide.
- The `TTY` session which uses the XKB config from the `xkb` module and assigns a bitmap font in the TTY. Consoles can not support Nerd fonts or glyphs.

### docker

- Enables `Docker` and `Docker Compose` support. It uses the Linux Kernel's `OverlayFS` storage driver over `Btrfs` for caching and speed. `Btrfs` might be preferred for its `CoW` (copy-on-write).
- Live restore is enabled which doesn't close the containers when `dockerd` is down. Because `dockerd` talks to `containerd-shim`, the containers can still be up but they cannot be communicated with, until `dockerd` comes back online.
- Auto pruning is set up which prunes images not used by container older than 7 days on a timer run by `systemd` weekly.
- Build Cache's Garbage Collection is set with a default allocated space of `5GB`. It has been allocated a maximum of `512MB` for local build cache and `30GB` for all build cache for a duration of 30 days.
- CDI (Container Device Interface) is enabled which allows the usage of GPUs or other devices with Docker.
- If `nftables` is enabled in the [network](modules/network.nix) module, then set firewall backend for docker to `nftables` becaues `iptables` is disabled when enabling it in NixOS. Also adds `nftables` to `$PATH` which docker can recognize.

### locale

- Sets up timezone as `Asia/Kolkata` and sets i18n settings for default language to be `en_IN` with `LC_MESSAGES` set as `en_US` because of preference. en_US uses `color, honor` whereas en_IN uses `colour, honour`.
- The default keyboard layout. `XKB` allows you to modify your keyboard layouts, even from completely different keyboard layouts other than `QWERTY` like `Dvorak`, `Colemak` and `3l`. But here, English(India) is enabled which activates the third level key on Right Alt and has the ₹, natively on (AltGr+4)
  `NOTE: AltGr is just Right Alt. It can be used to add more symbols and typography natively in keyboard as third level. Examples can be found in the dotfiles repository.`

### networking

- NetworkManager is enabled which uses `systemd-resolved` for DNS processing mode instead of its default built-in. The default option operates on a flat list with priority given to the first server, and does not have caching. `systemd-resolved` is a separate process and it handles DNS processing better.
- NetworkManager assigns a stable MAC address for each WiFi Network. The MAC address for a WiFi network wouldn't change, but different networks will be given a different MAC address, furthermore during scanning, it always gives a random MAC address. WiFi Powersave is also enabled which reduces bandwidth, it enables the networkmanager to sleep longer and have longer durations of inactivity, but saving battery power.
- Add `nftables` support rather than the default `iptables`, because it is a newer version and combines `iptables`, `ip6tables`, `arptables`, `ebtables`.
- `systemd-resolved` has support for `DNSSEC` and `DNSOverTLS`. DNSSEC uses cryptographic signed DNS records which adds trust to the record further, but it is intentionally not set to strict because of old university networks. DNSOverTLS allows encrypted DNS requests, and is also left relaxed for the same reason stated above.
- `FallbackDNS` has been set to `Cloudflare` and `Google`, which is preferred last after `DHCP`. `DHCP` is dynamic which asks the router for the DNS servers that it prefers. Here router is usually the DHCP server, but they can be separate as well. Just `DNS` option in `resolved.conf` gives parallel requests to both global nameservers and DHCP preferred servers, which is not ideal and setting global nameservers without either, prefers the global servers.
- `Wireshark` creates a user group `wireshark` and gives `dumpcap` capabilities (usually `CAP_NET_RAW` and `CAP_NET_ADMIN`) to run it without `sudo`, so that specific user groups without `wheel` group can still have access to `wireshark` programs.

### nvidia

- It uses NVIDIA's stable package for the driver and uses a open source module.
- `Modesetting` is enabled which allows the kernel to change display modes such as `resolution` and `refresh rate`. The kernel parameter, `nvidia_drm.modeset=1` must be set at boot to enable this.
- DynamicBoost is enabled which uses `nvidia-powerd` to balance performance or give improved performance by managing the power between CPU and GPU.
- PowerManagement is turned on through `systemd` and saving power on `PRIME Offload` is also enabled.
- NVIDIA has `Optimus PRIME` which allows Hybrid GPUs to perform better. It has three modes:
  - `Offload`: This gives the lightweight tasks to the integrated iGPU and the heavy tasks to the separate dGPU which is run using `nvidia-offload`. This allows the usage of NVIDIA because usually iGPU has direct ports and is enabled by default.
  - `Sync`: This hands the lightweight and heavy tasks to the NVIDIA dGPU but the display task is given to the iGPU.
  - `Reverse Sync`: This is the opposite of sync where the display is handled by iGPU.
- The module uses `Offload` and mentions the correct bus numbers which is needed to enable `PRIME`.
- `nvidia-container-toolkit` helps access containers on NVIDIA, which is needed for docker.

### ollama

- Ollama service is run by systemd under user `ollama` with the `ollama-cuda` package, so that NVIDIA GPUs can be utilized.
- A custom `mkModel` function, takes in a base model, context window and number of output tokens to create a new model with the modified parameters on the base. It is run as a systemd Oneshot service, which exits as `active(exited)` state.
- `Flash Attention` is turned on by default. `Number of Parallel` Requests is set to 1 and `KV Cache` is quantised.
- The custom models are loaded from `config.ollama.models` declared by the host.

### swap

- Swap is used when the RAM is either full or for `hibernation`.
- `Hibernation` works by writing the RAM contents on the disk, on the swap device (which is a file in this case) and the kernel loads the contents of swap when it is turned back on.
- This module allocates some space for the swapfile and the discard policy "once", clears the whole swap area on boot and doesn't discard it while the host is running.
- The swapfile offset is found, which is required for hibernation (using the `filefrag` command).
- Power management is enabled for `Suspend-to-RAM`. It is different from hibernation as the system is still on and consumes power whereas in hibernation, the system is turned completely off.
- `Zswap` is enabled which is used to give the illusion of having more RAM, as older unused pages are compressed with zstd and kept in RAM. The Pool starts filling up once the Kernel decides to swap pages. Once the pool becomes full, until the pool reaches the threshold (90% as default) of capacity by draining its older pages, it starts accepting pages again. The difference between `Zram` and `Zswap` is, Zram puts the newer pages onto the disk if a swap device is connected to the RAM, keeping older pages compressed in memory, where Zswap follows the hierarchy and keeps the newer pages on disk compressed and older pages on the disk.

```

```
