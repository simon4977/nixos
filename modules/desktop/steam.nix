{
  flake.modules.nixos.steam = { pkgs, ... }: {
    programs.steam.enable = true;
    programs.steam.package = pkgs.steam.override {
      extraEnv = {
        STEAM_FORCE_DESKTOPUI_SCALING = "2";
      };
    };
  };
}
