{
  imports = [
    ./home-manager.nix
    ./system/boot.nix
    ./system/environment.nix
    ./system/limits.nix
    ./system/nix.nix
    ./system/auto-upgrade.nix
    ./system/timezone.nix
    ./system/users.nix

    ./hardware/audio.nix
    ./hardware/bluetooth.nix
    ./services/network-manager.nix
    ./services/docker.nix

    ./packages
    ./desktop/fonts.nix
    ./desktop/session.nix
    ./desktop/sddm.nix
    ./desktop/xdg-portal.nix
    ./desktop/niri.nix
  ];
}
