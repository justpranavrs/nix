# Git
{ pkgs, ... }:

{
  imports = [
    ./gh.nix
    ./lazygit.nix
  ];

  programs.git = {
    enable = true;

    # $XDG_CONFIG_HOME/git/config
    settings = {
      user = {
        name = "justpranavrs";
        email = "185223721+justpranavrs@users.noreply.github.com";
        useConfigOnly = true; # avoid guessing user.name and user.email.
      };

      init.defaultBranch = "main";

      diff = {
        algorithm = "histogram"; # a better recent diff algorithm
        colorMoved = "plain"; # shows moved lines with different colors
      };

      alias = {
        st = "status"; # git st
        lo = "log --oneline --graph --all"; # git lo
      };

      merge.conflictStyle = "zdiff3"; # on merge conflicts, shows the original code too.

      push = {
        autoSetupRemote = true; # automatically find remote branch
        followTags = true; # automatically push tags.
      };
      pull.rebase = true; # automatic rebase without "--rebase"

      branch.sort = "-committerdate"; # sort by recent commits for branch.

      commit.verbose = true;
      status.showUntrackedFiles = "all"; # show all files recursively in "git status"

      tag.sort = "version:refname"; # sort by semantic versioning.
      column.ui = "auto"; # try to display in columns for "branch", "tag", "clean" and "status".

      grep.lineNumber = true;
      help.autoCorrect = "prompt";
    };
  };

  home.packages = with pkgs; [ lazygit ];
}
