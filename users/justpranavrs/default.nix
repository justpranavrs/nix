# justpranavrs
{ pkgs, ... }:

let
  username = "justpranavrs";
in
{
  home-manager.users.${username} = {
    imports = [
      ./home

      ../options.nix # custom options for each user
    ];

    # options
    config.user.terminal = pkgs.kitty;
  };

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel" # sudo access
      "networkmanager" # view, modify and control networks
      "docker" # access to docker daemon
      "audio" # for realtime scheduling

      "wireshark" # custom group for access to wireshark programs
    ];
    shell = pkgs.zsh; # default shell set to zsh
  };
}
