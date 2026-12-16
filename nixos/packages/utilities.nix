{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    # 文件、归档和系统工具
    fd
    bc
    zip
    unzip
    dua
    busybox
    fastfetch
    nh

    # 网络
    wget
    curl
    gping
    openssl
    dae

    # Niri、剪贴板与桌面控制
    inputs.xwayland-satellite.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.nsticky.packages.${pkgs.stdenv.hostPlatform.system}.nsticky
    xclip
    wl-clipboard
    wl-kbptr
    wlrctl
    brightnessctl
    ddcutil

    # 媒体与主题
    glib
    cairo
    adwaita-qt6
    adwaita-qt
    adwaita-icon-theme
    matugen
    cava
    wf-recorder
    ffmpeg
  ];
}
