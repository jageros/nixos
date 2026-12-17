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
  # SSH for jager
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      AllowUsers = [ "jager" ];
      PermitRootLogin = "no";
      PubkeyAuthentication = true;
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  system.stateVersion = "26.11";
}
