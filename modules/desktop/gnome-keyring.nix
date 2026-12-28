{
  flake.modules.homeManager.gnome-keyring = { pkgs, ... }: {
    home.packages = [ pkgs.gnome-keyring ];
  };

  flake.modules.nixos.gnome-keyring =
    { ... }:
    {
      security.pam.services.login.enableGnomeKeyring = true;
    };
}
