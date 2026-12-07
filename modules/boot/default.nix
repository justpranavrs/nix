# Boot Loader
{ lib, ... }:
let
  windowsBootPartition = "4f5cc7a5-e823-4621-80d9-848f77b21ec6";

  # Theme
  themeColors = import ../theme.nix;
in
{
  boot = {
    tmp = {
      cleanOnBoot = true;
      useTmpfs = true;
      tmpfsSize = "40%";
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
      timeout = lib.mkDefault 15;
      grub.enable = false; # Disable GRUB because default is !config.boot.isContainer

      # EFI
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot";
      };

      # Limine
      limine = {
        enable = true;
        enableEditor = true;
        maxGenerations = lib.mkDefault 16;
        additionalFiles = {
          "limine/font.bin" = ./font.F14; # Font: PHXEGA8
        };

        style = {
          backdrop = null;
          wallpapers = [ ];

          graphicalTerminal = themeColors // {
            enable = true;

            font = {
              scale = "2x2";
              spacing = 1;
            };

            margin = 0;
            marginGradient = 0;
          };

          interface = {
            brandingColor = "f2efe8";
            helpColor = "82aaff";
            helpColorBright = "9ab8ff";
          };
        };

        extraConfig = ''
          term_font: boot():/limine/font.bin
          term_font_size: 8x16
        '';

        extraEntries = ''
          /Windows 11
            comment: Windows 11 Boot Manager
            protocol: efi
            path: guid(${windowsBootPartition}):/EFI/Microsoft/Boot/bootmgfw.efi
        ''; # Windows
      };
    };
  };
}
