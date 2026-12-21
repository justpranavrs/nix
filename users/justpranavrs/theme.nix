# Theme
{ pkgs, ... }:

{
  font = {
    name = "AnnotationM Nerd Font Mono";
    package = pkgs.nerd-fonts.annotationmono; # AnnotationM Nerd Font Mono
  };

  palette = {
    # base colors
    background = "#08090d";
    foreground = "#f2efe8";

    # 16-color ANSI
    color0 = "#b7b5b0";
    color1 = "#ff806f";
    color2 = "#79d09e";
    color3 = "#efcb69";
    color4 = "#8bb4ed";
    color5 = "#d5a2e5";
    color6 = "#80d3da";
    color7 = "#f2efe8";
    color8 = "#cac7c1";
    color9 = "#ff9c8d";
    color10 = "#99ddb5";
    color11 = "#f6dc8b";
    color12 = "#aac9f3";
    color13 = "#e4bbed";
    color14 = "#a2e1e5";
    color15 = "#fffdf8";

    # cursor colors
    cursor = "#ffca72";
    cursor_text_color = "#08090d";

    # selection colors
    selection_background = "#30281d";
    selection_foreground = "#fff8eb";

    # tab colors
    tab_bar_background = "#08090d";
    tab_bar_margin_color = "#08090d";
    active_tab_foreground = "#08090d";
    active_tab_background = "#ffca72";
    inactive_tab_foreground = "#cac7c1";
    inactive_tab_background = "#161821";
  };
}
