# Display
{ pkgs, ... }:

{

  # Niri, wayland compositor
  programs.niri = {
    enable = true;
  };

  # Add Display system-wide packages.
  environment.systemPackages = with pkgs; [
    brightnessctl # read and control device brightness
  ];
}
