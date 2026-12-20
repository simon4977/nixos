{
  flake.modules.nixos.fonts = { pkgs, ... }: {
    fonts.packages = with pkgs.nerd-fonts; [
      fira-code
      hack
      jetbrains-mono
    ];
  };
}
