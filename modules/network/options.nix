# Options
{ lib, pkgs, ... }:

let
  inherit (lib) types mkOption mkEnableOption;

  # list of network capabilities to be granted to a system package
  networkCaps = types.enum [
    "cap_net_raw" # use RAW and PACKET sockets and bind to any socket for proxying
    "cap_net_admin" # configure interfaces, nftables, routing tables, promiscuous modes
    "cap_net_bind_service" # bind a socket to internet domain privileged ports
    "cap_bpf" # employ privileged BPF operations
    "cap_audit_read" # allow reading the audit log via multilink netlink socket
  ];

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
          type = types.listOf networkCaps;
          default = [ ];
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
        type = types.listOf types.package;
        default = [ ];
        description = "List of network packages installed without granting any extra capabilities";
      };

      systemPackages = mkOption {
        type = types.attrsOf networkPackageType;
        default = { };
        description = "Packages to be installed and given extra network capabilities";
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
