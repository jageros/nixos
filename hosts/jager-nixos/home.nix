{ lib, ... }: {
  imports = [
    ./variables.nix
    ../../home
  ];

  nixpkgs.overlays = lib.mkForce null;

  home.stateVersion = "26.11";
  programs.home-manager.enable = true;
}
