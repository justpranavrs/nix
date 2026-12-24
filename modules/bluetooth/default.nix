# Bluetooth
{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [ ./options.nix ];

  # Enable bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true; # bluetooth controller is powered on boot
    settings = {
      General = {
        # enables DBus experimental interfaces.
        # shows battery charges of connected devices on older supported adapters and enables Bluetooth LE audio.
        Experimental = config.bluetooth.enableExperimental;
      };
    };
  };

  # The default wireplumber settings for Bluetooth already enable A2DP, BAP and HFP. It doesn't enable HSP because
  # of the inability of some headsets to not work with both "hsp_ag" and "hfp_ag" enabled. It also adds all codecs
  # as its list of available codecs (spc, aac, ldac, aptx, lc3, opus). It also enables mSBC, SBC-XQ codecs.
  # It also enables "enable-hw-volume" which enables the hardware device to control its volume as well.
  # The quality of LDAC is set to adaptive.

  # mpris-proxy for bluetooth which enables the bluetooth device to control playback settings.
  systemd.user.services.mpris-proxy = {
    description = "MPRIS proxy";
    after = [
      # starts this service after these targets below
      "network.target"
      "sound.target"
    ];
    # starts automatically after user session starts
    wantedBy = [ "default.target" ];
  };

  # tui for bluetooth manager, instead of bluetoothctl which is the native cli option.
  environment.systemPackages = with pkgs; [ bluetui ];
}
