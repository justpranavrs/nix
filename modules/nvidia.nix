# NVIDIA
{ config, ... }:

{
  hardware.graphics.enable = true;
  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    nvidiaSettings = true;
    open = true;
    videoAcceleration = true;
    modesetting.enable = true;
  };
  hardware.nvidia-container-toolkit.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
}
