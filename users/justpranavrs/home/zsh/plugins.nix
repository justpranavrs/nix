# Zsh Plugins
{ pkgs, ... }:

{
  programs.zsh = {
    # zsh-autosuggestions
    autosuggestion.enable = true;

    # zsh-history-substring-search
    historySubstringSearch = {
      enable = true;
      searchUpKey = "^[[A";
      searchDownKey = "^[[B";
    };

    # fast-syntax-highlighting
    fastSyntaxHighlighting.enable = true;
  };
}
