{ inputs, ... }:
{
  flake.modules.homeManager.zen = {
    imports = [ inputs.zen-browser.homeModules.default ];

    programs.zen-browser = {
      enable = true;
      profiles.default.isDefault = true;
    };

    stylix.targets.zen-browser.profileNames = [ "default" ];
  };
}
