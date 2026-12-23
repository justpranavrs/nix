# Options
{ lib, ... }:

let
  inherit (lib) mkOption mkEnableOption types;

  colorType = types.strMatching "[[:xdigit:]]{6}";
  paletteType = types.strMatching "([[:xdigit:]]{6};){7}[[:xdigit:]]{6}";
in
{
  options = {
    theme = {
      colors = {
        background = mkOption {
          type = types.nullOr (types.strMatching "([[:xdigit:]]{6}|[[:xdigit:]]{8})");
          default = null;
          description = "Background color in (TTRRGGBB) or (RRGGBB).";
        };

        foreground = mkOption {
          type = types.nullOr colorType;
          default = null;
          description = "Foreground color in (RRGGBB).";
        };

        brightBackground = mkOption {
          type = types.nullOr colorType;
          default = null;
          description = "Bright Background color in (RRGGBB).";
        };

        brightForeground = mkOption {
          type = types.nullOr colorType;
          default = null;
          description = "Bright Foreground in (RRGGBB).";
        };

        palette = mkOption {
          type = types.nullOr paletteType;
          default = null;
          example = "cac7c1;ff9c8d;99ddb5;f6dc8b;aac9f3;e4bbed;a2e1e5;fffdf8";
          description = "Palette in the format of 8 colors (RRGGBB) separated by ';'";
        };

        brightPalette = mkOption {
          type = types.nullOr paletteType;
          default = null;
          example = "cac7c1;ff9c8d;99ddb5;f6dc8b;aac9f3;e4bbed;a2e1e5;fffdf8";
          description = "Bright Palette in the format of 8 colors (RRGGBB) separated by ';'";
        };
      };
    };
  };
}
