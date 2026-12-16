{ config, ... }: {
  imports = [
    ../../nixos/nvidia.nix
    ../../core/nixos.nix
    ./pkg.nix
    ./hardware-configuration.nix
    ./variables.nix
  ];

  home-manager.users."${config.var.username}" = import ./home.nix;

  hardware.cpu.intel.updateMicrocode = true;
  system.stateVersion = "26.11";
}
