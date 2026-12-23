# Options
{ lib, pkgs, ... }:

let
  inherit (lib) types mkOption mkEnableOption;

  networkPackageType = types.submodule (
    {
      name,
      config,
      ...
    }:
    {
      options = {
        package = mkOption {
          type = types.package;
          default = pkgs.${name};
          defaultText = lib.literalExpression "pkgs.<name>";
          description = "Package that is required to be installed";
        };

        source = mkOption {
          type = types.str;
          default = "${config.package}/bin/${name}";
          defaultText = lib.literalExpression "<package>/bin/<name>";
          description = "Path to the executable file in the package.";
        };

        capabilities = mkOption {
          type = types.str;
          default = "cap_net_raw,cap_net_admin+eip";
          description = "File capabilities granted to the wrapper.";
        };
      };
    }
  );
in
{
  options.network = {
    members = mkOption {
      type = types.listOf types.str;
      default = [ ];
      example = [
        "alice"
        "bob"
        "trudy"
      ];
      description = ''
        List of all usernames who belong to the 'network' Unix group.

        Users will have access to extra networking tools such as
        wireshark, tcpdump, bind.dnsutils and traceroute on the host.
      '';
    };

    utils = {
      enable = mkEnableOption "network utilities";
      packages = mkOption {
        type = types.attrsOf networkPackageType;
        default = { };
        description = "List of packages to be installed and given network capabilities";
      };

      wireshark = {
        enable = mkEnableOption "wireshark";
        tui = mkOption {
          type = types.bool;
          default = true;
          description = "If true enables TUI else defaults to GUI";
        };
      };
    };
  };
}
