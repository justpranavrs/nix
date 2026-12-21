# Lazydocker
{ config, ... }:

let
  userPalette = config.user.theme.palette;
in
{
  programs.lazydocker = {
    enable = true;

    # $XDG_CONFIG_HOME/lazydocker/config.yml
    settings = {
      # GUI
      gui = {
        theme = {
          activeBorderColor = [
            userPalette.cursor
            "bold"
          ];
          inactiveBorderColor = [ userPalette.inactive_tab_foreground ];
          selectedLineBgColor = [ userPalette.selection_background ];
        };

        sidePanelWidth = 0.3; # width of the side panel
        showBottomLine = false; # show the bottom line about shortcuts
        expandFocusedSidePanel = true; # focused side panel has more height than others (accordian effect)
      };
    };
  };
}
