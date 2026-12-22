# Aliases
{
  config,
  lib,
  osConfig,
  ...
}:

let
  inherit (lib) mkIf mkMerge getExe;

  cpgm = config.programs;
  fuzzelBinPath = cpgm.zsh.sessionVariables.FUZZEL_BIN_PATH or null;
  docker = osConfig.virtualisation.docker;
in
{
  programs.zsh.shellAliases = mkMerge [
    # kitty
    (mkIf cpgm.kitty.enable {
      ssh = "kitten ssh";
      sshl = "TERM=xterm-256color ssh";
    })

    # nvim
    (mkIf cpgm.neovim.enable (
      let
        nvim = getExe cpgm.neovim.finalPackage;
      in
      {
        nv = nvim;
      }
    ))

    # git
    (mkIf cpgm.git.enable (
      let
        git = getExe cpgm.git.package;
      in
      {
        gst = "${git} status -s";
        glo = "${git} lo";
        gc = "${git} commit";
        gcm = "${git} commit -m";
        gp = "${git} push";
        gpf = "${git} push --force-with-lease";
        gl = "${git} pull";
        ga = "${git} add";
        gaa = "${git} add --all";
        gau = "${git} add --update";
        gd = "${git} diff";
        gdh = "${git} diff HEAD";
        grv = "${git} remote -v";
      }
    ))

    # eza
    (mkIf cpgm.eza.enable (
      let
        eza = getExe cpgm.eza.package;
      in
      {
        ls = "${eza} --icons=auto";
        ll = "${eza} -lh --icons --git";
        la = "${eza} -lah --icons --git";
        lt = "${eza} --tree --icons=auto --level=5";
      }
    ))

    # bat
    (mkIf cpgm.bat.enable {
      cat = getExe cpgm.bat.package;
    })

    # fuzzel scripts
    (mkIf (fuzzelBinPath != null) {
      fuzzel-menu = "${fuzzelBinPath}/menu.zsh";
      fuzzel-session = "${fuzzelBinPath}/session.zsh";
    })

    # docker
    (mkIf docker.enable (
      let
        d = getExe docker.package;
      in
      {
        dlo = "${d} logs -f";
        dps = "${d} ps";
        dstp = "${d} stop";
        drm = "${d} rm";
        drmf = "${d} rm -f";
        dxcit = "${d} exec -it";
        dcm = "${d} compose";
        dcu = "${d} compose up -d";
        dcd = "${d} compose down";
      }
    ))

    {
      nixos-rebuild = "sudo nixos-rebuild";
    }
  ];
}
