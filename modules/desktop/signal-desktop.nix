{
  flake.modules.homeManager.signal-desktop = { pkgs, ... }: {
    home.packages = [ pkgs.signal-desktop ];
  };
}
