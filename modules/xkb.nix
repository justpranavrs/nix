# Keyboard
{
  # Configure keymap in X11
  services.xserver.xkb = {
    # English(India)
    layout = "in"; # India
    variant = "eng";
  }; # adds a third level key at right alt (AltGr) with AltGr+4 set as "₹".
}
