{
  flake.modules.homeManager.bitwarden-desktop = { pkgs, ... }: {
    home.packages = [ pkgs.bitwarden-desktop ];
  };
}
