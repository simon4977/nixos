{
  flake.modules.homeManager.zed =
    { pkgs, ... }:
    {
      programs.zed-editor = {
        enable = true;
        extensions = [ "nix" ];
        extraPackages = with pkgs; [
          nixd
          nixfmt
        ];
        userSettings = {
          vim_mode = true;
          relative_line_numbers = "enabled";
        };
      };
    };
}
