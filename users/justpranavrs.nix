# Username: justpranavrs
{ pkgs, ... } :

{
  users.users.justpranavrs = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ]; # Enable ‘sudo’ for the user.
    shell = pkgs.zsh; # default shell set to zsh
    packages = with pkgs; [
      git
      github-cli
      stow

      # Shell
      zsh
      zoxide
      starship # prompt
      bat # modern replacement for cat
      eza # modern replacement for ls
      ripgrep # modern replacement for grep
      fzf # fuzzy finder
      btop # monitor of resources
      moor # pager

      ghostty # terminal emulator

      firefox # browser
      fuzzel
    ];
  };
}

