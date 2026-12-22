# .zshenv
{ config, lib, ... }:

let
  cpgm = config.programs;
  czsh = cpgm.zsh;
  cxdg = config.xdg;
  cusr = config.user;
in
{
  programs.zsh = {
    # sets ZDOTDIR
    dotDir = "${cxdg.configHome}/zsh";

    sessionVariables = lib.mkMerge [
      (lib.mkIf cpgm.kitty.enable {
        KITTY_CONFIG_DIRECTORY = "${cxdg.configHome}/kitty";
      })
      {
        # Editors
        EDITOR = lib.getExe (if cpgm.neovim.enable then cpgm.neovim.finalPackage else cusr.editor);
        VISUAL = czsh.sessionVariables.EDITOR;

        # Terminal
        TERMINAL = lib.getExe cusr.terminal;

        # Pager
        PAGER = lib.getExe cusr.pager;
        MANPAGER = czsh.sessionVariables.PAGER;

        # GPG
        GPG_TTY = "$TTY";

        # Fuzzel
        FUZZEL_BIN_PATH = "${cxdg.binHome}/fuzzel";

        # Go
        GOPATH = "${cxdg.dataHome}/go";
        GOMODCACHE = "${cxdg.cacheHome}/go/mod";

        # NPM
        NPM_CONFIG_CACHE = "${cxdg.cacheHome}/npm";
      }
    ];

    # add to the end of .zshenv
    envExtra = ''
      # Personal binaries
      typeset -U path
      path=("${czsh.sessionVariables.GOPATH}/bin" "${cxdg.binHome}" $path)
    '';
  };
}
