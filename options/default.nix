# Options
{ lib, ... }:

let
  inherit (lib) mkOption mkEnableOption types;

  GUIDType = types.strMatching "[[:xdigit:]]{8}-[[:xdigit:]]{4}-[[:xdigit:]]{4}-[[:xdigit:]]{4}-[[:xdigit:]]{12}";
  busIDType = types.strMatching "([[:print:]]+:[0-9]{1,3}(@[0-9]{1,10})?:[0-9]{1,2}:[0-9])?";
  colorType = types.strMatching "[[:xdigit:]]{6}";
  paletteType = types.strMatching "([[:xdigit:]]{6};){7}[[:xdigit:]]{6}";
in
{
  options = {
    boot.windowsBootPartitionUUID = mkOption {
      type = GUIDType;
      description = "PARTUUID of the system's windows boot partition. Must be from a GPT Partition Table.";
    };

    nvidia = {
      nvidiaBusId = mkOption {
        type = busIDType;
        default = "";
        description = ''
          Bus ID of the NVIDIA GPU. Can be found using "lshw", after converting from hexadecimal to decimal.

          If "lshw" returns "PCI:64:0:0", the bus id is "PCI:100:0:0".
        '';
      };

      amdgpuBusId = mkOption {
        type = busIDType;
        default = "";
        description = ''
          Bus ID of the AMD iGPU. Can be found using "lshw", after converting from hexadecimal to decimal.

          If "lshw" returns "PCI:64:0:0", the bus id is "PCI:100:0:0".
        '';
      };
    };

    ollama = {
      enable = mkEnableOption "ollama";

      models = mkOption {
        default = [ ];
        description = "List of custom models to build and initiate as systemd oneshot services.";
        type = types.listOf (
          types.submodule {
            options = {
              name = mkOption {
                type = types.nonEmptyStr;
                description = "Name of the custom model to create.";
              };

              base = mkOption {
                type = types.nonEmptyStr;
                description = "Base Ollama model used to tune the parameters for the custom model.";
              };

              ctx = mkOption {
                type = types.ints.positive;
                default = 4096;
                description = "Context window size in tokens.";
              };

              out = mkOption {
                type = types.either types.ints.positive (types.enum [ (-1) ]);
                default = -1;
                description = "Maximum output tokens to generate. -1 means no limit.";
              };
            };
          }
        );
      };
    };

    storage = {
      luksDevice = mkOption {
        type = types.str;
        description = "The Name of the LUKS device mapping";
      };
      tmpfs = {
        enable = mkEnableOption "mounting /tmp on RAM";

        size = mkOption {
          type = types.oneOf [
            types.str
            types.ints.positive
          ];
          default = "50%";
          description = ''
            The Maximum limit of allocated space for tmpfs instance.
            Accepts a suffix of K, M or G for kilo, mega and giga.
            Also accepts a suffix "%" to limit tmpfs based on the size of RAM.
            If no unit is specified, the value is treated in the number of bytes.

            ::: {.note}
            The allocated size is rounded off to a multiple of PAGE_SIZE.
            :::
          '';
        };
      };
    };

    swapfile = {
      filename = mkOption {
        type = types.nonEmptyStr;
        default = "/swap/swapfile";
        description = "Destination of the swapfile.";
      };

      fileOffset = mkOption {
        type = types.ints.positive;
        description = "File offset in my current system.";
      };

      fileSize = mkOption {
        type = types.ints.positive;
        description = "Size of the swapfile in MiB.";
      };

      resumeDevice = mkOption {
        type = types.str;
        default = "";
        description = "Device for manual resume attempt during boot.";
      };
    };

    theme = {
      colors = {
        background = mkOption {
          type = types.nullOr (types.strMatching "([[:xdigit:]]{6}|[[:xdigit:]]{8})");
          default = null;
          description = "Background color in (TTRRGGBB) or (RRGGBB).";
        };

        foreground = mkOption {
          type = types.nullOr colorType;
          default = null;
          description = "Foreground color in (RRGGBB).";
        };

        brightBackground = mkOption {
          type = types.nullOr colorType;
          default = null;
          description = "Bright Background color in (RRGGBB).";
        };

        brightForeground = mkOption {
          type = types.nullOr colorType;
          default = null;
          description = "Bright Foreground in (RRGGBB).";
        };

        palette = mkOption {
          type = types.nullOr paletteType;
          default = null;
          example = "cac7c1;ff9c8d;99ddb5;f6dc8b;aac9f3;e4bbed;a2e1e5;fffdf8";
          description = "Palette in the format of 8 colors (RRGGBB) separated by ';'";
        };

        brightPalette = mkOption {
          type = types.nullOr paletteType;
          default = null;
          example = "cac7c1;ff9c8d;99ddb5;f6dc8b;aac9f3;e4bbed;a2e1e5;fffdf8";
          description = "Bright Palette in the format of 8 colors (RRGGBB) separated by ';'";
        };
      };
    };

    wireshark = {
      enable = mkEnableOption "wireshark";
    };
  };
}
