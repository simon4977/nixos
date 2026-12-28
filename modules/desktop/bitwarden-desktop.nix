{
  flake.modules.homeManager.bitwarden-desktop =
    { config, pkgs, ... }:
    {
      home.packages = [ pkgs.bitwarden-desktop ];

      home.file.".mozilla/native-messaging-hosts/.keep".text = "";

      systemd.user.services.bitwarden = {
        Unit = {
          Description = "Bitwarden desktop client";
          PartOf = [ config.wayland.systemd.target ];
          After = [ config.wayland.systemd.target ];
        };
        Service = {
          ExecStart = "${pkgs.bitwarden-desktop}/bin/bitwarden --autostart";
          Restart = "on-failure";
        };
        Install.WantedBy = [ config.wayland.systemd.target ];
      };
    };
}
