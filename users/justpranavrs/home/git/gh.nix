# Github CLI
{ lib, ... }:

{
  programs.gh = {
    enable = lib.mkDefault true;
    hosts = {
      # host specific configuration written to $XDG_CONFIG_HOME/gh/hosts.yml
      "github.com" = {
        git_protocol = "https";
        user = "justpranavrs";
      };
    };

    # $XDG_CONFIG_HOME/gh/config.yml
    settings = {
      # The current version of the config schema
      version = 1;
      # What protocol to use when performing git operations. Supported values: ssh, https
      git_protocol = "https";
      # When to interactively prompt. This is a global config that cannot be overridden by hostname. Supported values: enabled, disabled
      prompt = "enabled";
      # Preference for editor-based interactive prompting. This is a global config that cannot be overridden by hostname. Supported values: enabled, disabled
      prefer_editor_prompt = "disabled";
      # Whether to prefer expiring credentials that gh refreshes automatically when logging in, without passing --expiring. Supported values: enabled, disabled
      expiring_credentials = "disabled";
      # Aliases allow you to create nicknames for gh commands
      aliases = {
        co = "pr checkout";
      };
      # Whether to copy one-time OAuth device codes to the clipboard. Supported values: enabled, disabled
      clipboard = "enabled";
      # Whether to display labels using their RGB hex color codes in terminals that support truecolor. Supported values: enabled, disabled
      color_labels = "enabled";
      # Whether customizable, 4-bit accessible colors should be used. Supported values: enabled, disabled
      accessible_colors = "disabled";
      # Whether an accessible prompter should be used. Supported values: enabled, disabled
      accessible_prompter = "disabled";
      # Whether to use an animated spinner as a progress indicator. If disabled, a textual progress indicator is used instead.
      spinner = "enabled";
      # Whether telemetry is enabled, disabled, or logging. Supported values: enabled, disabled, log
      telemetry = "disabled";
    };

    gitCredentialHelper = {
      enable = true; # enables credential helper which helps login without passwords.
      hosts = [
        "https://github.com"
        "https://gist.github.com"
      ]; # domains to enable the credential helper
    };
  };
}
