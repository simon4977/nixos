{
  flake.modules.homeManager.fooyin = { pkgs, ... }: {
    home.packages = [ pkgs.fooyin ];
  };
}
