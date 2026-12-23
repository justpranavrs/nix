# nix

<a href="https://nixos.org/" target="_blank">
    :snowflake: NixOS Configuration with NixOS 26.11 :snowflake:
</a>

## Installation

- To install and configure this repository. Start by cloning the repository.

```bash
git clone https://github.com/justpranavrs/nix.git
```

- Set the flake directory in `flake.root` in [flake.nix](./flake.nix).

```nix
# details about the nix flake.
flake = {
    root = "/home/justpranavrs/nix"; # modify the flake directory to the absolute path location in the system.

};
```

> A host needs to import the necessary [modules](./modules) it requires.
> The host would also need to set its [options](./options/default.nix).
> The entrypoint file should be saved at `hosts/<hostname>/default.nix`.
> The host should then be declared in `flake.nix`.

> A user would need to set the [options](./users/options.nix) for the nix home manager.
> The entrypoint for the home manager should be saved at `users/<username>/home/default.nix`.
> The user should then be added in `flake.nix` as `hostModules` in the desired host.

For more detailed documentation, Refer [here](./docs).
