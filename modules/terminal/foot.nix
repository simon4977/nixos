{
  flake.modules.homeManager.foot =
    { lib, ... }:
    {
      programs.foot = {
        enable = true;
        settings = {
          main.pad = "2x2 center";
          mouse.hide-when-typing = "yes";
          csd.preferred = "none";
          text-bindings = lib.listToAttrs (
            map (n: {
              name = "\\x1b[${toString (48 + n)};5u";
              value = "Control+${toString n}";
            }) (lib.range 0 9)
          );
        };
      };
    };
}
