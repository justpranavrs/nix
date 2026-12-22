# Window Rules
{
  wayland.windowManager.niri.settings._children = [
    # Give applications, its rounded borders from compositor, rather than
    # client side.
    {
      window-rule = {
        geometry-corner-radius = 12;
        clip-to-geometry = true;
      };
    }

    # Floating terminal, on top of all other applications.
    {
      window-rule = {
        match._props.app-id = "^floatterm$";
        open-floating = true;
        default-column-width = {
          proportion = 0.9;
        };
        default-window-height = {
          proportion = 0.85;
        };
      };
    }
  ];
}
