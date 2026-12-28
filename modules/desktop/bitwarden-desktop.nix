{
  flake.modules.homeManager.bitwarden-desktop = { pkgs, ... }: {
    home.packages = [ pkgs.bitwarden-desktop ];

    home.file.".mozilla/native-messaging-hosts/.keep".text = "";
  };
}
