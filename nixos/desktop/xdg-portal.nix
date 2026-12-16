{ lib, pkgs, inputs, ... }:
{
  xdg.portal = {
    enable = true;
    # programs.niri 已经提供 GNOME 和 GTK 后端。
    extraPortals = [
      inputs.loaf.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    config = {
      common = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = "loaf";
      };
      niri = {
        default = [ "gnome" "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "gnome" ];
        # 禁用 Nautilus 后，Niri 模块默认把文件选择器设为 GTK。
        "org.freedesktop.impl.portal.FileChooser" = lib.mkForce "loaf";
      };
    };
  };
}
