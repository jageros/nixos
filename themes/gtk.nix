{
  pkgs,
  config,
  inputs,
  ...
}:
let
  # Noctalia 跟随壁纸生成强调色。只固定深色表面和正文，透明度由 Niri 处理。
  darkSurfaces = ''
    @import url("noctalia.css");
    @define-color window_bg_color #0E1117;
    @define-color window_fg_color #D6DEE9;
    @define-color view_bg_color @window_bg_color;
    @define-color view_fg_color @window_fg_color;
    @define-color headerbar_bg_color #141923;
    @define-color headerbar_fg_color @window_fg_color;
    @define-color sidebar_bg_color @headerbar_bg_color;
    @define-color sidebar_fg_color @window_fg_color;
    @define-color popover_bg_color #1A202B;
    @define-color popover_fg_color @window_fg_color;
    @define-color dialog_bg_color @popover_bg_color;
    @define-color dialog_fg_color @window_fg_color;
    @define-color card_bg_color @popover_bg_color;
    @define-color card_fg_color @window_fg_color;
  '';
in {
      dconf.settings = {
        "org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
        };
      };

      home.pointerCursor = {
		enable = true;
        gtk.enable = true;
        x11.enable = true;
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        size = 18;
      };

      qt = {
        enable = true;
        platformTheme.name = "gtk4";
      };

      gtk = {
        enable = true;
        theme = {
          # 与 Noctalia 的 GTK 模板和切换脚本保持一致。
          name = "adw-gtk3-dark";
          package = pkgs.adw-gtk3;
        };
        iconTheme = {
		  name = "Fluent";
		  package = pkgs.fluent-icon-theme;
        };
        gtk3.extraConfig = {
            gtk-application-prefer-dark-theme=1;
        };
        gtk4.extraConfig = {
            gtk-application-prefer-dark-theme=1;
        };
        gtk3.extraCss = darkSurfaces;
        gtk4.extraCss = darkSurfaces;
		font = {
		  name = "Comic Code";
		  size = 11;
		};
      };
}
