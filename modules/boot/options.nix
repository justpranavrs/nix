# Boot Options
{ lib, ... }:

let
  inherit (lib) mkOption mkEnableOption types;

  GUIDType = types.strMatching "[[:xdigit:]]{8}-[[:xdigit:]]{4}-[[:xdigit:]]{4}-[[:xdigit:]]{4}-[[:xdigit:]]{12}";
in
{
  options = {
    boot.windowsBootPartitionUUID = mkOption {
      type = GUIDType;
      description = "PARTUUID of the system's windows boot partition. Must be from a GPT Partition Table.";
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
  };
}
