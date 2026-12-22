# Zsh Plugins
{ pkgs, ... }:

{
  programs.zsh = {
    # zsh-autosuggestions
    autosuggestion.enable = true;

    # zsh-history-substring-search
    historySubstringSearch = {
      enable = true;
      searchUpKey = "^[OA";
      searchDownKey = "^[OB";
    };

    # fast-syntax-highlighting
    fastSyntaxHighlighting.enable = true;
  };
}
