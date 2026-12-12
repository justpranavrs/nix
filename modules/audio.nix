# Audio
{ pkgs, lib, ... }:

{
  # Enable Realtime kit, which enables realtime scheduling to user processes on demand.
  security.rtkit.enable = true;

  # Enable Pipewire
  services.pipewire = {
    enable = true;
    alsa = {
      enable = true; # ALSA is the kernel level sound layer
      support32Bit = true;
    };
    pulse.enable = lib.mkDefault true; # backward compatibility with PulseAudio

    wireplumber = {
      # session manager for pipewire.
      enable = true;
    };
  };

  # Add Audio system-wide packages.
  environment.systemPackages = with pkgs; [
    wiremix # tui mixer for pipewire
    playerctl # controlling media libraries that implement MPRIS
  ];
}
