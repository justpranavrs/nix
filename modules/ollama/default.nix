# Ollama
{
  config,
  pkgs,
  lib,
  ...
}:

let
  colm = config.ollama;

  # create a new model on base with varying context window and output tokens
  mkModel =
    {
      name,
      base,
      ctx,
      out,
    }:
    {
      "ollama-${name}" =
        let
          file = ''
            FROM ${base}

            PARAMETER num_ctx ${toString ctx}
            PARAMETER num_predict ${toString out}
          '';
        in
        {
          after = [
            "ollama.service"
            "ollama-model-loader.service"
          ]; # start after ollama and after it has loaded the models
          requires = [
            "ollama.service"
            "ollama-model-loader.service"
          ]; # requires ollama
          wantedBy = [ "multi-user.target" ]; # starts when any user logs in
          path = [ config.services.ollama.package ];
          environment = {
            HOME = config.services.ollama.home;
          };
          script = ''
            ollama create ${name} -f ${pkgs.writeText "${name}.Modelfile" file}
          '';
          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            Restart = "on-failure";
            RestartSec = "2s";
          }; # shows active(exited) state
        };
    };
in
{
  imports = [ ./options.nix ];

  services.ollama = {
    enable = colm.enable;
    package = pkgs.ollama-cuda; # ollama package supported by modern NVIDIA GPUs
    user = "ollama"; # the user under which the systemd service will run.

    # default port to access ollama service is 11434.
    # default home directory for ollama user is /var/lib/ollama

    loadModels = lib.unique (map (model: model.base) colm.models); # download these models as soon as service starts
    environmentVariables = {
      OLLAMA_FLASH_ATTENTION = lib.mkDefault "1"; # uses less memory for longer contexts
      OLLAMA_KV_CACHE_TYPE = lib.mkDefault "q8_0"; # quantisation precision of the kv cache
      OLLAMA_NUM_PARALLEL = lib.mkDefault "1"; # number of parallel requests to handle at a time
    };
  };

  # initiate and install custom models with varying parameters
  systemd.services = lib.mkIf colm.enable (lib.mkMerge (map (mkModel) colm.models));
}
