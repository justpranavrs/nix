# Inputs
{
  # Defines the input devices configuration for
  # - Keyboard
  # - Touchpad
  # - Mouse
  # - Trackpoint
  # - Trackball
  wayland.windowManager.niri.settings.input = {
    # Keyboard
    keyboard = {
      # X Keyboard Extension
      xkb = {
        layout = "in-ext"; # Custom layout
        variant = "basic"; # Default variant
        options = "caps:escape"; # Map the "caps lock" to "escape" key, effectively disabling "caps lock"
        model = "pc104"; # US ANSI 104-key keyboard.
      };
      # Enable numlock on startup.
      numlock = { };
    };

    # Pointing Devices

    # Touchpad
    touchpad = {
      tap = { }; # tap-to-click
      dwt = { }; # disables the trackpad while typing.

      # Below turns on natural scrolling. Commenting it out turns on traditional scrolling.
      # natural-scroll = { };

      # Uses two fingers to scroll
      scroll-method = "two-finger";
    };

    # Mouse
    mouse = {
      # Below turns on natural scrolling. Commenting it out turns on traditional scrolling.
      # natural-scroll = { };
    };

    # Trackpoint
    trackpoint = {
      off = { }; # disable trackpoint since I don't have one.
    };

    # Trackball
    trackball = {
      off = { }; # disable trackball since I don't have one.
    };

    # Make the mouse warp (move) to the center of newly focused windows.
    # Feels better in keyboard only workflows.
    warp-mouse-to-focus = { };

    # Focus windows and outputs automatically when moving the mouse into them.
    # Setting max-scroll-amount="0%" makes it work only on windows already fully on screen.
    focus-follows-mouse._props.max-scroll-amount = "0%";

    # Switching to the same workspace by index twice will switch back to the previous workspace.
    workspace-auto-back-and-forth = { };
  };
}
