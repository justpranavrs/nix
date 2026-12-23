# Ollama Options
{ lib, ... }:

let
  inherit (lib) mkOption mkEnableOption types;

  modelType = types.submodule {
    options = {
      name = mkOption {
        type = types.nonEmptyStr;
        description = "Name of the custom model to create.";
      };

      base = mkOption {
        type = types.nonEmptyStr;
        description = "Base Ollama model used to tune the parameters for the custom model.";
      };

      ctx = mkOption {
        type = types.ints.positive;
        default = 4096;
        description = "Context window size in tokens.";
      };

      out = mkOption {
        type = types.either types.ints.positive (types.enum [ (-1) ]);
        default = -1;
        description = "Maximum output tokens to generate. -1 means no limit.";
      };
    };
  };
in
{
  options.ollama = {
    enable = mkEnableOption "ollama";

    models = mkOption {
      default = [ ];
      description = "List of custom models to build and initiate as systemd oneshot services.";
      type = types.listOf modelType;
    };
  };
}
