# NixOS config

NixOS + home-manager configuration for a single host, `framework`. Everything is declared as a flake using the dendritic pattern: [flake-parts](https://flake.parts) + [import-tree](https://github.com/vic/import-tree), so every `.nix` file under `modules/` is a flake module loaded automatically.

## Layout

```
modules/
  hosts/       framework.nix — the feature list
  system/      fonts, hibernate, home-manager, nix, nixos, syncthing, ...
  desktop/     hyprland, noctalia, stylix, zen, steam, ...
  terminal/    foot, zsh, starship, zoxide, ...
  editors/     helix, neovim, zed
  git/         git, gh, jujutsu, gitui, delta, tuicr
  cli/         bat, btop, eza, fd, fzf, ripgrep, yazi, ...
  containers/  docker, lazydocker, stremio
  agents/      pi
```

Each file defines one feature, named after the package it configures. A feature can have a NixOS half (`flake.modules.nixos.<name>`: boot, services, fonts) and a Home Manager half (`flake.modules.homeManager.<name>`: packages, program modules, generated config). Nothing is enabled by being loaded — `modules/hosts/framework.nix` holds a single `features` list, and a feature only exists once its name is added there. An unknown name fails the build.

## Usage

```sh
sudo nixos-rebuild switch --flake .                 # apply
nix eval --raw .#nixosConfigurations.framework.config.system.build.toplevel.drvPath  # check eval
nix fmt                                             # format (nixfmt)
nix flake update <input>                            # bump an input
```
