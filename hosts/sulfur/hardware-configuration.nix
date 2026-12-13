{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  # TODO: Figure out if this is needed.
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # Kernel parameters.
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "rtsx_pci_sdmmc"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];
  boot.supportedFilesystems = [ "btrfs" ];

  # TODO: Migrate to disk labels.

  # Main partition.
  boot.initrd.luks.devices."enc".device = "/dev/disk/by-uuid/dbe94e31-2e5d-4e55-91c1-3a39855a8008";
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/477ecaa7-a166-4de0-9da8-0ecd74f20330";
    fsType = "btrfs";
    options = [
      "subvol=root"
      "compress=zstd"
    ];
  };
  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/477ecaa7-a166-4de0-9da8-0ecd74f20330";
    fsType = "btrfs";
    options = [
      "subvol=home"
      "compress=zstd"
    ];
  };
  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/477ecaa7-a166-4de0-9da8-0ecd74f20330";
    fsType = "btrfs";
    options = [
      "subvol=nix"
      "compress=zstd"
      "noatime"
    ];
  };

  # Boot partition.
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/12CE-A600";
    fsType = "vfat";
    options = [
      "uid=0"
      "gid=0"
      "fmask=0077"
      "dmask=0077"
    ];
  };

  # Swap partition.
  swapDevices = [ ];

  # Some other settings.
  networking.useDHCP = lib.mkDefault true;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
