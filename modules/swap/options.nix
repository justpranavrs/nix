# Swap Options
{ lib, ... }:

let
  inherit (lib) mkOption mkEnableOption types;
in
{
  options.swapfile = {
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
}
