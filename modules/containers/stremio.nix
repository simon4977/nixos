{
  flake.modules.homeManager.stremio = { pkgs, ... }: {
    home.packages = with pkgs; [
      stremio-linux-shell
      stremio-service
    ];
  };
}
