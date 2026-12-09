# NVIDIA
{ config, ... }:

{
  hardware.graphics.enable = true; # enable graphics driver.
  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.stable; # stable package to use

    nvidiaSettings = true; # install nvidia-settings and it uses GTK.
    # enable open source kernel module. this also enables GPU System Processor on the card.
    open = true;
    videoAcceleration = true;
    modesetting.enable = true; # enable changing modes.
  };
  hardware.nvidia-container-toolkit.enable = true; # used for virtualisation (docker)
  services.xserver.videoDrivers = [ "nvidia" ];
}
