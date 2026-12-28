# NixOS config

NixOS + home-manager configuration for a single host, `framework` (Framework Laptop 13, Intel Core Ultra). Everything is declared as a flake using the dendritic pattern: [flake-parts](https://flake.parts) + [import-tree](https://github.com/vic/import-tree), so every `.nix` file under `modules/` is a flake module loaded automatically.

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

## Highlights

- **Window manager**: [Hyprland](https://hyprland.org) with noctalia-greeter
- **Theming**: [Stylix](https://github.com/nix-community/stylix) with one Base16 scheme, applied consistently to foot, btop, bat, fzf, helix, starship, yazi, gtk and more; gitui and Neovim read the palette directly
- **Neovim**: Nix installs, Lua configures — plugins and LSP/formatters through home-manager, plain Lua config under `home/config/nvim`, `nixd` reads options from this flake
- **Full-disk encryption** with suspend-to-disk (hibernate) support
- **Secrets**: none in Nix (the store is world-readable) — shell secrets live in an untracked, mode-600 file sourced by zsh

## Usage

```sh
sudo nixos-rebuild switch --flake .                 # apply
nix eval --raw .#nixosConfigurations.framework.config.system.build.toplevel.drvPath  # check eval
nix fmt                                             # format (nixfmt)
nix flake update <input>                            # bump an input
```

> **Note:** `hosts/framework/hardware-configuration.nix` is machine-specific and outside `modules/` (import-tree skips it). Replace it with your own `nixos-generate-config` output if you fork this.
