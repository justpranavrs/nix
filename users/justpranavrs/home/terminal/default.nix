# Terminal
{ config, ... }:

{
  imports = [
    ./kitty.nix # kitty terminal
    ./ghostty.nix # ghostty terminal
  ];
}
