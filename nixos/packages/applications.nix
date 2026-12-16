{ pkgs, inputs, ... }:
{
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [
        pkgs.libepoxy
        pkgs.gtk3
        pkgs.webkitgtk_4_1
        pkgs.wayland
        pkgs.libglvnd
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    font-manager
    qimgv
    nwg-look
    libreoffice
    inputs.ccal.packages.${pkgs.stdenv.hostPlatform.system}.default
    wechat
    telegram-desktop
    feishu
    discord
  ];
}
