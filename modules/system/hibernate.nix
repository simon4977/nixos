{
  flake.modules.nixos.hibernate = {
    boot.resumeDevice = "/dev/mapper/luks-01d18b3c-1f34-4563-ae33-8a302a431b34";

    boot.initrd.luks.devices."luks-01d18b3c-1f34-4563-ae33-8a302a431b34".keyFile =
      "/etc/cryptsetup-keys.d/swap.key";

    boot.initrd.secrets."/etc/cryptsetup-keys.d/swap.key" = "/etc/cryptsetup-keys.d/swap.key";

    environment.etc."systemd/sleep.conf".text = ''
      [Sleep]
      HibernateDelaySec=60min
    '';

    services.logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
  };
}
