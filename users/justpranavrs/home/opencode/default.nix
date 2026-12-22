# Opencode
{
  config,
  osConfig,
  lib,
  ...
}:

let
  ollamaService = osConfig.services.ollama; # ollama system-wide service
  ollamaServiceEndpoint = "http://${ollamaService.host}:${toString ollamaService.port}/v1";
in
{
  imports = [ ./mcp.nix ];

  programs.opencode = {
    enable = true;
    enableMcpIntegration = true; # take servers from programs.mcp.servers

    # $XDG_CONFIG_HOME/opencode/opencode.json
    settings = {
      permission = {
        websearch = "allow";
      };

      # get the list of providers
      provider = lib.attrsets.mergeAttrsList [
        (lib.optionalAttrs ollamaService.enable {
          # if ollama is enabled then load the custom models onto opencode's config
          ollama = {
            npm = "@ai-sdk/openai-compatible";
            name = "Ollama";
            options = {
              baseURL = ollamaServiceEndpoint;
            };
            models = lib.listToAttrs (
              map (
                model:
                lib.nameValuePair model.name {
                  inherit (model) name;
                  limit = {
                    context = model.ctx;
                    output = if model.out == -1 then model.ctx else model.out;
                  };
                }
              ) osConfig.ollama.models
            );
          };
        })
      ];
    };
  };
}
