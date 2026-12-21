{
  flake.modules.homeManager.foot =
    { lib, ... }:
    {
      programs.foot = {
        enable = true;
      };
    };
}
