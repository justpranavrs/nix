# Localisation
{ lib, ... }:

{
  # Set your time zone.
  time.timeZone = lib.mkDefault "Asia/Kolkata";

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "en_IN"; # english (india)
    extraLocales = [ "en_US.UTF-8/UTF-8" ]; # english (us)
    extraLocaleSettings = {
      LC_MESSAGES = "en_US.UTF-8"; # prefer US english for words like "-or/-our" and "-er/-re".
    };
  };
}
