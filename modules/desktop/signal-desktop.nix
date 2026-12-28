{
  flake.modules.homeManager.signal-desktop =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      home.packages = [ pkgs.signal-desktop ];

      systemd.user.services.signal = {
        Unit = {
          Description = "Signal desktop client";
          PartOf = [ config.wayland.systemd.target ];
          After = [ config.wayland.systemd.target ];
        };
        Service = {
          ExecStart = "${lib.getExe pkgs.signal-desktop} --use-tray-icon --start-in-tray";
          Restart = "on-failure";
        };
        Install.WantedBy = [ config.wayland.systemd.target ];
      };
    };
}
