{
  flake.modules.homeManager.nixfmt-tree = { pkgs, ... }: {
    home.packages = [ pkgs.nixfmt-tree ];
  };
}
