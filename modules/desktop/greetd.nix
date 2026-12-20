{
  flake.modules.nixos.greetd =
    { lib, pkgs, ... }:
    {
      services.greetd = {
        enable = true;
        settings.default_session.command = "${lib.getExe pkgs.tuigreet} --time --remember --cmd niri-session";
      };
    };
}
