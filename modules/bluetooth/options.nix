# Bluetooth Options
{ lib, ... }:

{
  options.bluetooth = {
    enableExperimental = lib.mkEnableOption "whether to enable experimental options";
  };
}
