# Termshark
{ pkgs, ... }:

{
  # symlink termshark configuration files
  xdg.configFile = {
    "termshark" = {
      source = ./default-truecolor.toml;
      target = "termshark/default-truecolor.toml";
    };
    "wireshark" = {
      source = ./colorfilters;
      target = "wireshark/colorfilters";
    };
  };

  home.packages = with pkgs; [
    termshark
  ];
}
