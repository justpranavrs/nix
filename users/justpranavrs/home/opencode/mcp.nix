# MCP Servers
{ config, lib, ... }:

{
  programs.mcp = {
    enable = true;

    servers = lib.attrsets.mergeAttrsList [
      (lib.optionalAttrs config.programs.firefox.enable {
        playwright = {
          command = "npx";
          args = [
            "-y"
            "@playwright/mcp@latest"
            "--browser"
            "moz-firefox"
            "--executable-path"
            "${lib.getExe config.programs.firefox.finalPackage}"
          ];
        };
      })
    ];
  };
}
