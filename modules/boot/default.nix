# Boot Loader
{ lib, ... }: 
let
  windowsBootPartition = "4f5cc7a5-e823-4621-80d9-848f77b21ec6";

  colors = {
    background = "ff222436";
    foreground = "c8d3f5";
    brightBackground = "ff27293f";
    brightForeground = "c8d3f5";
    palette = "1b1d2b;ff757f;c3e88d;ffc777;82aaff;c099ff;86e1fc;828bb8";
    brightPalette = "444a73;ff8d99;c7fb6d;ffd8ab;9ab8ff;caabff;b2ebff;c8d3f5";
  };
in
{
  boot = {
    tmp.cleanOnBoot = true;
    kernelParams = [
      "quiet"
      "splash"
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
          "limine/font.bin" = ./font.F16; # Font: SCRWL
        };

        style = {
          backdrop = null;
          wallpapers = [];
          
          graphicalTerminal = {
            enable = true;
            inherit (colors) background;
            inherit (colors) foreground;
            inherit (colors) brightBackground;
            inherit (colors) brightForeground;
            inherit (colors) palette;
            inherit (colors) brightPalette;

            font = {
              scale = "2x2";
              spacing = 1;
            };

            margin = 0;
            marginGradient = 0;
          };
          
          interface = {
            brandingColor = "2";
            helpColor = "82aaff";
            helpColorBright = "9ab8ff";
          };
        }; 

        extraConfig = ''
          term_font: boot():/limine/font.bin
          term_font_size: 8x16
          remember_last_entry: yes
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

