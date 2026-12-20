{
  config,
  lib,
  modulesPath,
  ...
}:
{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "thunderbolt"
    "nvme"
    "usb_storage"
    "sd_mod"
  ];
  boot.kernelModules = [ "kvm-intel" ];

  boot.initrd.luks.devices = {
    "luks-d5fa601d-3920-4934-9ad8-7c099f63c620".device =
      "/dev/disk/by-uuid/d5fa601d-3920-4934-9ad8-7c099f63c620";
    "luks-01d18b3c-1f34-4563-ae33-8a302a431b34".device =
      "/dev/disk/by-uuid/01d18b3c-1f34-4563-ae33-8a302a431b34";
  };

  fileSystems."/" = {
    device = "/dev/mapper/luks-d5fa601d-3920-4934-9ad8-7c099f63c620";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/1134-90BA";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  swapDevices = [ { device = "/dev/mapper/luks-01d18b3c-1f34-4563-ae33-8a302a431b34"; } ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.npu.enable = true;
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
