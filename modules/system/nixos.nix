{
  flake.modules.nixos.nixos = { pkgs, ... }: {
    boot.kernelPackages = pkgs.linuxPackages_latest;
    boot.plymouth.enable = true;
    boot.consoleLogLevel = 3;
    boot.kernelParams = [
      "quiet"
      "udev.log_priority=3"
      "rd.udev.log_priority=3"
      "systemd.show_status=auto"
      "rd.systemd.show_status=auto"
    ];
    boot.loader.limine = {
      enable = true;
      efiSupport = true;
    };
    boot.loader.efi.canTouchEfiVariables = true;

    networking.networkmanager.enable = true;

    time.timeZone = "Europe/Dublin";
    i18n.defaultLocale = "en_GB.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_IE.UTF-8";
      LC_IDENTIFICATION = "en_IE.UTF-8";
      LC_MEASUREMENT = "en_IE.UTF-8";
      LC_MONETARY = "en_IE.UTF-8";
      LC_NAME = "en_IE.UTF-8";
      LC_NUMERIC = "en_IE.UTF-8";
      LC_PAPER = "en_IE.UTF-8";
      LC_TELEPHONE = "en_IE.UTF-8";
      LC_TIME = "en_IE.UTF-8";
    };

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    hardware.bluetooth.enable = true;
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;
  };
}
