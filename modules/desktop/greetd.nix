{
  flake.modules.nixos.greetd =
    { lib, pkgs, ... }:
    {
      boot.initrd.kernelModules = [ "i915" ];
      boot.consoleLogLevel = 3;

      services.greetd = {
        enable = true;
        settings.default_session.command = "${lib.getExe pkgs.tuigreet} --time --remember --cmd Hyprland";
      };
    };
}
