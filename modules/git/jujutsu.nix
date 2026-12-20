{
  flake.modules.homeManager.jujutsu = { pkgs, ... }: {
    home.packages = [ pkgs.jujutsu ];
  };
}
