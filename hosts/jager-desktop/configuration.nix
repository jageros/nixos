{ config, ... }: {
  imports = [
    ../../nixos/hardware/nvidia.nix
    ../../nixos
    ./packages.nix
    ./hardware-configuration.nix
    ./variables.nix
  ];

  home-manager.users."${config.var.username}" = import ./home.nix;

  hardware.cpu.intel.updateMicrocode = true;
  system.stateVersion = "26.11";
}
