{ inputs, ... }:
{
  flake.modules.homeManager.zen = {
    imports = [ inputs.zen-browser.homeModules.default ];

    programs.zen-browser = {
      enable = true;
      profiles.default = {
        isDefault = true;
        settings."zen.view.compact.show-sidebar-and-toolbar-on-hover" = false;
      };
    };

    stylix.targets.zen-browser.profileNames = [ "default" ];
  };
}
