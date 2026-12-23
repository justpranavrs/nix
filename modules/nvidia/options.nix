# NVIDIA Options
{ lib, ... }:

let
  inherit (lib) mkOption mkEnableOption types;

  busIDType = types.strMatching "([[:print:]]+:[0-9]{1,3}(@[0-9]{1,10})?:[0-9]{1,2}:[0-9])?";
in
{
  options.nvidia = {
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
}
