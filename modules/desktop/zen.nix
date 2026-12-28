{ inputs, ... }:
{
  flake.modules.homeManager.zen = {
    imports = [ inputs.zen-browser.homeModules.default ];

    programs.zen-browser = {
      enable = true;
      profiles.default = {
        isDefault = true;
        settings."zen.view.compact.hide-tabbar" = false;
      };
    };

    stylix.targets.zen-browser.profileNames = [ "default" ];
  };
}
