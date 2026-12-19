# Docker
{
  config,
  pkgs,
  lib,
  ...
}:

{
  virtualisation.docker = {
    enable = true; # Enable docker
    storageDriver = lib.mkDefault "overlay2"; # uses linux kernel's overlayfs
    liveRestore = lib.mkDefault true; # container is still up when dockerd is down.
    # containerd-shim handles containers so dockerd is not required. But it cannot be accessed by docker.

    # set up autoPrune to save disk space with untagged images
    autoPrune = {
      enable = true;
      dates = lib.mkDefault "weekly"; # systemd timer runs weekly
      flags = [
        "--all"
        "--filter"
        "until=168h"
      ]; # remove all images not used by containers older than 7 days
    };

    daemon.settings = lib.mkMerge [
      {
        builder.gc = {
          # docker build cache garbage collection settings
          enabled = true;
          defaultReservedSpace = lib.mkDefault "5GB"; # minimum amount of reserved space for build cache
          policy = [
            {
              keepDuration = "48h"; # 2 days
              maxUsedSpace = "512MB"; # maximum space for local build cache is 512MB.
              filter = [ "type=source.local" ]; # local build cache
            }
            {
              keepDuration = "720h"; # 30 days
              reservedSpace = "5GB";
              maxUsedSpace = "30GB"; # maximum space for build cache is 30GB
            }
          ];
        };
        features.cdi = lib.mkDefault true; # cdi is a specification to standardize how devices are exposed to containers.
      }

      # Docker 29.0.0 added experimental support for "nftables" as firewall-backend. So if the option is enabled in networking,
      # the backend is set to "nftables".
      (lib.mkIf config.networking.nftables.enable {
        firewall-backend = "nftables";
      })
    ];

    # add "nftables" to $PATH for docker, so docker can access it.
    extraPackages = with pkgs; lib.optionals config.networking.nftables.enable [ nftables ];
  };

  # add docker-compose as a system-wide package.
  environment.systemPackages = with pkgs; [
    docker-compose
    lazydocker # tui for docker
  ];
}
