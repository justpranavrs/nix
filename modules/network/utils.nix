# Tools
{
  config,
  lib,
  pkgs,
  ...
}:

let
  cntw = config.network;
  cutl = cntw.utils;

  networkGroup = "netadmin"; # name of the network unix group.

  # add and assign a network package with its capabilities.
  mkNetPkgs = packages: {
    # assign package capabilities
    security.wrappers = lib.mapAttrs (name: pkg: {
      inherit (pkg) source capabilities;

      owner = "root";
      group = networkGroup;
      permissions = "u+rx,g+x,o-rwx";
    }) packages;

    # add the package
    environment.systemPackages = lib.mapAttrsToList (name: pkg: pkg.package) packages;
  };
in
{
  config = lib.mkIf cutl.enable (
    lib.mkMerge [
      {
        users.groups.${networkGroup}.members = cntw.members; # add members to the new network group

        environment.systemPackages = with pkgs; [
          libpcap # packet capture library
          bind.dnsutils # client side DNS utilities
        ];
      }
      (lib.mkIf cutl.wireshark.enable {
        # wireshark-cli
        programs.wireshark = {
          enable = true;
          package = if cutl.wireshark.tui then pkgs.wireshark-cli else pkgs.wireshark; # wireshark-cli without the GUI
          dumpcap.enable = true;
        };
        users.groups."wireshark".members = cntw.members; # add members to the wireshark group

        environment.systemPackages =
          with pkgs;
          lib.optionals cutl.wireshark.tui [
            termshark # tui for wireshark
          ];
      })
      (mkNetPkgs cutl.packages)
    ]
  );
}
