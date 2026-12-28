{
  flake.modules.nixos.noctalia-greeter = {
    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordlessSyncUsers = [ "simon" ];
      settings = {
        cursor.size = 24;
        keyboard.layout = "us";
        appearance.hide_logo = true;
      };
    };
  };
}
