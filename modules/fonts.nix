# Fonts
{ pkgs, ... }:

{
  fonts = {
    fontconfig.enable = true; # helps programs find fonts.
    packages = with pkgs; [
      nerd-fonts.annotationmono # AnnotationM Nerd Font Mono
    ];
  };
}
