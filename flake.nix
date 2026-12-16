{
  description = "jager-desktop · NixOS with Niri, Noctalia and Home Manager";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # Neovim 0.13.0, isolated from the system, kernel and NVIDIA package set.
    neovim-nixpkgs.url = "github:NixOS/nixpkgs/898d20eb25585b8c1943adfe41b3da52a14f4575";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Niri + Noctalia
    niri = {
      url = "github:obmutescences/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/v5.8.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    qylock = {
      url = "github:Darkkal44/qylock";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nsticky = {
      url = "github:lonerOrz/nsticky";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    xwayland-satellite = {
      url = "github:Supreeeme/xwayland-satellite";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Neovide 使用定制分支，由 flake.lock 固定修订。
    neovide = {
      url = "github:obmutescences/neovide";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    loaf = {
      url = "github:m-uvex/loaf-fm";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ccal = {
      url = "github:obmutescences/ccal";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, qylock, ... }: {
    nixosConfigurations.jager-desktop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        inputs.home-manager.nixosModules.home-manager
        qylock.nixosModules.default
        ./hosts/jager-desktop/configuration.nix
      ];
    };
  };
}
