# Nix
{ lib, ... }:

{
  nix = {
    # nix-collect-garbage
    gc = {
      automatic = lib.mkDefault true; # runs the garbage collector automatically.
      dates = "weekly"; # how often the garbage collection is performed.
    };

    # deduplicates identical files in nix-store which reduces disk usage.
    optimise = {
      # uses a systemd timer to run it automatically every week
      automatic = lib.mkDefault true;
      dates = "weekly";
    };

    settings.experimental-features = [
      "nix-command"
      "flakes"
    ]; # allow the usage of flakes.
  };

  nixpkgs.config.allowUnfree = lib.mkDefault true; # allow installation of proprietary software.
}
