{ inputs, ... }:
{
  flake.modules.nixos.home-manager =
    { config, lib, ... }:
    {
      imports = [ inputs.home-manager.nixosModules.home-manager ];

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "hm-bak";
      };

      environment.systemPackages = lib.concatMap (user: user.home.packages) (
        lib.attrValues config.home-manager.users
      );
    };

  flake.modules.homeManager.home-manager =
    { config, ... }:
    let
      repo = "${config.home.homeDirectory}/nixos";
    in
    {
      xdg.enable = true;

      _module.args = {
        inherit repo;
        link = path: config.lib.file.mkOutOfStoreSymlink "${repo}/home/${path}";
      };
    };
}
