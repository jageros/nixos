# Installation template only. After mounting the target filesystems, replace this
# file with the output of nixos-generate-config --root /mnt --show-hardware-config.
{ lib, modulesPath, ... }:
let
  btrfsSubvolume = name: {
    device = "/dev/disk/by-label/nixos";
    fsType = "btrfs";
    options = [ "subvol=${name}" ];
  };
in {
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  boot.initrd.availableKernelModules = [ "nvme" "vmd" "xhci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" ];
  boot.kernelModules = [ "kvm-intel" ];

  fileSystems = {
    "/" = btrfsSubvolume "root";
    "/home" = btrfsSubvolume "home";
    "/nix" = btrfsSubvolume "nix";
    "/boot" = {
      device = "/dev/disk/by-label/ESP";
      fsType = "vfat";
      options = [ "umask=0077" ];
    };
  };

  swapDevices = [ ];
  networking.useDHCP = lib.mkDefault true;
}
