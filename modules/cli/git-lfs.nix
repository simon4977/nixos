{
  flake.modules.homeManager.git-lfs = { pkgs, ... }: {
    home.packages = [ pkgs.git-lfs ];
  };
}
