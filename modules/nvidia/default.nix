# NVIDIA
{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [ ./options.nix ];

  hardware.graphics.enable = true; # enable graphics driver.
  hardware.nvidia = {
    package = lib.mkDefault config.boot.kernelPackages.nvidiaPackages.stable; # stable package to use

    nvidiaSettings = lib.mkDefault true; # install nvidia-settings and it uses GTK.
    # enable open source kernel module. this also enables GPU System Processor on the card.
    open = lib.mkDefault true;
    videoAcceleration = true;
    modesetting.enable = true; # enable changing modes on display by kernel.

    # nvidia-powerd to balance performance or gain improved performance
    dynamicBoost.enable = lib.mkDefault true;

    # power management through systemd
    powerManagement = {
      enable = lib.mkDefault true;
      finegrained = lib.mkDefault true; # experimental power management of PRIME offload
    };

    # PRIME: hybrid graphics
    # offload mode would mean lightweight tasks would be handled by AMD iGPU
    # whereas nvidia would handle the heavy tasks using "nvidia-offload".
    prime = {
      nvidiaBusId = config.nvidia.nvidiaBusId;
      amdgpuBusId = config.nvidia.amdgpuBusId;

      offload = {
        enable = true;
        enableOffloadCmd = true; # installs "nvidia-offload"
      };
    };
  };
  hardware.nvidia-container-toolkit.enable = lib.mkDefault true; # used for virtualisation (docker)
  services.xserver.videoDrivers = [
    "modesetting" # modesetting is done by kernel parameter set at boot "nvidia_drm.modeset=1"
    "nvidia"
  ];

  environment.systemPackages = with pkgs; [
    lshw # provides detailed information on hardware, which is needed to see bus configuration
  ];
}
