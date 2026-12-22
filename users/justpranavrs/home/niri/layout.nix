# Layout

{
  # Layout is the main factor behind Window Managers.
  # They define how windows are positioned and sized.
  wayland.windowManager.niri.settings.layout = {
    # Gaps around windows in logical pixels.
    gaps = 3;

    struts = {
      # shrink area occupied by windows
      left = 3;
      right = 3;
      bottom = 3;
    };

    # It centers the focused column when the previously focused column cannot completely
    # fit in the current view.
    center-focused-column = "on-overflow";

    # Always center when there is only one column.
    always-center-single-column = { };

    # Proportion of the window sizes that (Mod+R) toggles between the below list.
    # _children is used so that Nix doesn't override the same key again.
    preset-column-widths._children = [
      { proportion = 0.5; }
      { proportion = 0.66667; }
      { proportion = 1.0; }
    ];

    # Default column width of the window.
    default-column-width = {
      proportion = 0.66667;
    };

    # The selection that is drawn around active window.
    focus-ring = {
      off = { }; # disable focus-ring
    };

    # The border around every window, be it active or inactive.
    border = {
      off = { }; # disable borders
    };

    # Shadows around the windows.
    shadow = {
      off = { }; # disable shadows
    };
  };
}
