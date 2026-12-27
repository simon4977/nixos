{
  flake.modules.nixos.syncthing = {
    services.syncthing = {
      enable = true;
      user = "simon";
      dataDir = "/home/simon";
      configDir = "/home/simon/.config/syncthing";
      openDefaultPorts = true;
    };
  };
}
