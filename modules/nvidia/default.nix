# NVIDIA
{
  config,
  pkgs,
  lib,
  ...
}:

let
  cvrt = config.virtualisation;
in
{
  imports = [ ./options.nix ];

  hardware.graphics.enable = true; # enable graphics driver.
  hardware.nvidia = {
    package = config.nvidia.package;

    # enable open source kernel module. this also enables GPU System Processor on the card.
    open = true;
    videoAcceleration = true;
    modesetting.enable = true; # enable changing modes on display by kernel.

    # nvidia-powerd to balance performance or gain improved performance
    dynamicBoost.enable = config.nvidia.enableDynamicBoost;

    # power management through systemd
    powerManagement = {
      enable = true;
      finegrained = config.nvidia.enableFinegrainedPowerManagement; # experimental power management of PRIME offload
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

  # Provides CDI support, for most setups, only declaring these three will suffice.
  # Will have to add more services as I begin using them.
  hardware.nvidia-container-toolkit.enable =
    cvrt.containerd.enable or cvrt.docker.enable or cvrt.podman.enable; # used for virtualisation (docker)

  services.xserver.videoDrivers = [
    "modesetting" # modesetting is done by kernel parameter set at boot "nvidia_drm.modeset=1"
    "nvidia"
  ];

  environment.systemPackages = with pkgs; [
    lshw # provides detailed information on hardware, which is needed to see bus configuration
  ];
}
