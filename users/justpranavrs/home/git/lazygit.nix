# Lazygit
{ config, ... }:

let
  userPalette = config.user.theme.palette;
in
{
  programs.lazygit = {
    enable = true;
    enableZshIntegration = config.home.shell.enableZshIntegration; # adds the `lg` wrapper function

    # $XDG_CONFIG_HOME/lazygit/config.yml
    settings = {
      disableStartupPopups = true; # disable startup popups
      quitOnTopLevelReturn = true; # hitting "Esc" exits
      promptToReturnFromSubprocess = false;
      notARepository = "skip"; # if not a git repository, opens the most recent repository.

      # GUI
      gui = {
        showCommandLog = false;
        showRandomTip = false;
        sidePanelWidth = 0.3; # width of the side panel
        showBottomLine = false; # show the bottom line about shortcuts
        showPanelJumps = false;
        expandFocusedSidePanel = true; # focused side panel has more height than others (accordian effect)
        expandedSidePanelWeight = 8; # weightage of the expanded side panel when focused

        showRootItemInFileTree = false; # don't show "/"
        showFileTree = false; # switch to plain view

        statusPanelView = "allBranchesLog";

        # customized side panels
        sidePanels = [
          [
            "status"
            "branches"
            "tags"
            "remotes"
          ]
          [
            "files"
            "worktrees"
            "submodules"
          ]
          [
            "commits"
            "stash"
            "reflog"
          ]
        ];

        # theme
        theme = {
          activeBorderColor = [
            userPalette.cursor
            "bold"
          ];
          inactiveBorderColor = [ userPalette.inactive_tab_foreground ];
          selectedLineBgColor = [ userPalette.selection_background ];
          inactiveViewSelectedLineBgColor = [ userPalette.inactive_tab_background ];

          # Branch colors
          branchColorPatterns = {
            "^(feat|feature)/" = "green";
            "^fix/" = "yellow";
            "^dependabot/" = "blue";
            "main" = "red";
          };
        };
      };

      # Git
      git.truncateCopiedCommitHashesTo = 6;

      # Custom Keybinds
      keybinding.files.openStatusFilter = "F";

      # Custom Commands
      customCommands = [
        {
          key = "n";
          context = "localBranches";
          prompts = [
            {
              type = "menu";
              title = "What kind of branch is it?";
              key = "BranchType";
              options = [
                {
                  name = "feature";
                  value = "feature";
                }
                {
                  name = "fix";
                  value = "fix";
                }
                {
                  name = "docs";
                  value = "docs";
                }
              ];
            }
            {
              type = "input";
              title = "What is the new branch name?";
              key = "BranchName";
            }
          ];
          command = "git checkout -b {{.Form.BranchType}}/{{.Form.BranchName}}";
        }
      ];
    };
  };
}
