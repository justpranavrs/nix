# Boot Loader
{ lib, settings, ... }:

{
  boot = {
    tmp = {
      cleanOnBoot = true; # clean /tmp on boot.
      useTmpfs = settings.boot.tmpfs.enable; # mounts /tmp on RAM.
      tmpfsSize = settings.boot.tmpfs.size; # size of /tmp on RAM
    };
    kernelParams = [
      "quiet"
      "splash" # plymouth
      "nvidia_drm.modeset=1" # Kernel manages display and graphic buffers
      "amd_pstate=active" # Hardware decides the CPU clock frequency
    ];
    consoleLogLevel = 3;

    # Plymouth
    plymouth.enable = true;

    loader = {
      timeout = lib.mkDefault 15; # timeout before bootloader chooses the default partition.
      grub.enable = false; # Disable GRUB because default is !config.boot.isContainer

      # EFI
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot";
      };

      # Limine
      limine = {
        enable = true;
        enableEditor = lib.mkDefault true;
        maxGenerations = lib.mkDefault 16;
        additionalFiles = {
          "limine/font.bin" = ../assets/font.F14; # Font: PHXEGA8
        };

        # styling of the bootloader.
        style = {
          backdrop = null;
          wallpapers = [ ];

          graphicalTerminal = lib.mkMerge [
            settings.theme.colors
            {
              enable = true;

              font = {
                scale = "2x2";
                spacing = 1;
              };

              margin = 0;
              marginGradient = 0;
            }
          ];

          interface = {
            brandingColor = "f2efe8";
            helpColor = "82aaff";
            helpColorBright = "9ab8ff";
          };
        };

        extraConfig = ''
          term_font: boot():/limine/font.bin
          term_font_size: 8x14
        ''; # extra configuration not natively supported by Nix.

        extraEntries = ''
          /Windows 11
            comment: Windows 11 Boot Manager
            protocol: efi
            path: guid(${settings.boot.windowsBootPartitionUUID}):/EFI/Microsoft/Boot/bootmgfw.efi
        ''; # Windows
      };
    };
  };
}
