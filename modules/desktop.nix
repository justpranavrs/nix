# Desktop
{ pkgs, lib, ... }:

{
  # Niri, wayland compositor
  programs.niri = {
    enable = true;
    useNautilus = lib.mkDefault false; # disable Nautilus as file-chooser for xdg-desktop-portal-gnome
  };

  fonts = {
    fontconfig.enable = true; # helps programs find fonts.
    packages = with pkgs; [
      nerd-fonts.annotationmono # AnnotationM Nerd Font Mono
    ];
  };

  # Console (TTY)
  console = {
    font = "Lat2-Terminus16";
    useXkbConfig = true; # use services.xserver.xkb.options.
  };

  # add desktop system-wide packages.
  environment.systemPackages = with pkgs; [
    brightnessctl # read and control device brightness
  ];
}
