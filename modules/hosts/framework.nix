{
  inputs,
  self,
  config,
  lib,
  ...
}:
let
  user = "simon";

  features = [
    "bat"
    "battery-charge-thresholds"
    "bitwarden-desktop"
    "btop"
    "delta"
    "docker"
    "dolphin"
    "eza"
    "fastfetch"
    "fd"
    "fonts"
    "fooyin"
    "foot"
    "fprintd"
    "fzf"
    "gh"
    "git"
    "gitui"
    "gnome-keyring"
    "helix"
    "herdr"
    "hibernate"
    "home-manager"
    "hyprland"
    "jq"
    "jujutsu"
    "lazydocker"
    "localsend"
    "neovim"
    "nix"
    "nixfmt-tree"
    "nixos"
    "noctalia"
    "noctalia-greeter"
    "pi"
    "picard"
    "pipewire"
    "ripgrep"
    "signal-desktop"
    "starship"
    "steam"
    "stremio"
    "stylix"
    "syncthing"
    "tealdeer"
    "tuicr"
    "wl-clipboard"
    "yazi"
    "zed"
    "zen"
    "zoxide"
    "zsh"
  ];

  inherit (config.flake.modules) nixos homeManager;

  feature =
    name:
    lib.throwIfNot (nixos ? ${name} || homeManager ? ${name}) "unknown feature: ${name}" {
      imports = lib.optional (nixos ? ${name}) nixos.${name};
      home-manager.sharedModules = lib.optional (homeManager ? ${name}) homeManager.${name};
    };
in
{
  flake.nixosConfigurations.framework = inputs.nixpkgs.lib.nixosSystem {
    modules = map feature features ++ [
      inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3
      ../../hosts/framework/hardware-configuration.nix
      {
        nixpkgs.hostPlatform = "x86_64-linux";
        networking.hostName = "framework";
        system.configurationRevision = self.rev or self.dirtyRev or null;
        system.stateVersion = "26.11";

        users.users.${user} = {
          isNormalUser = true;
          extraGroups = [
            "docker"
            "networkmanager"
            "video"
            "wheel"
          ];
        };

        home-manager.users.${user}.home.stateVersion = "26.11";
      }
    ];
  };
}
