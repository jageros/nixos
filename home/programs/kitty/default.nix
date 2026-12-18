let
  # The matching Neovim UI sets this window variable only while it is active.
  editorKeys = [
    "ctrl+f" "ctrl+b"
  ] ++ builtins.map (key: "ctrl+shift+" + key) [
    "s" "w" "d" "c" "x" "v" "a" "z" "r" "slash"
    "f" "g" "o" "t" "e" "l" "p" "b" "k" "comma" "period" "minus" "backslash"
  ];
  passToEditor = builtins.concatStringsSep "\n" (
    builtins.map (key: "map --when-focus-on var:in_editor " + key) editorKeys
  );
in
{
  xdg.configFile = {
    "kitty/current-theme.conf".source = ./theme.conf;
    "kitty/shaders" = {
      source = ./shaders;
      recursive = true;
    };
  };

  programs.kitty = {
    enable = true;
    keybindings = {
      "ctrl+tab" = "next_tab";
      "super+c" = "copy_to_clipboard";
      "super+v" = "paste_from_clipboard";
      "super+t" = "new_tab";
      "super+w" = "close_tab";
      # Niri forwards Command+W with Control so it does not re-enter its binding.
      "ctrl+super+w" = "close_tab";
      "super+n" = "new_os_window";
      "super+shift+w" = "close_os_window";
      "super+shift+[" = "previous_tab";
      "super+shift+]" = "next_tab";
    };
    font.name = "Comic Code";
    font.size = 11;
    settings = {
      # 窗口透明度由 Niri 统一处理，避免和 Kitty 的背景透明度叠加。
      background_opacity = "1.0";
      scrollback_lines = 10000;
      initial_window_width = 1200;
      initial_window_height = 600;
      update_check_interval = 0;
      enable_audio_bell = false;
      confirm_os_window_close = "0";
      remember_window_size = "no";
      disable_ligatures = "never";
      url_style = "curly";
      cursor_shape = "Underline";
      cursor_underline_thickness = 3;
      window_padding_width = 10;
      cursor_trail = 1;
      # 0 = 每次光标移动都触发 trail，闪电 shader 才能响应逐字输入
      cursor_trail_start_threshold = 0;
      allow_remote_control = true;
    };
    extraConfig = ''
      bold_font        auto
      bold_italic_font auto

      scrollback_pager nvim -u NONE -R -M -c 'lua require("kitty+page")(INPUT_LINE_NUMBER)' -
      cursor_trail_decay 0.5 1
      map ctrl+f send_key right
      map ctrl+b send_key left
      map ctrl+shift+f show_scrollback
      ${passToEditor}
      modify_font cell_width 110%
      modify_font cell_height 4px
      visual_bell_color               none

      wayland_titlebar_color          system
      macos_titlebar_color            system

      custom_shaders smooth-cursor-fireworks

      include current-theme.conf
    '';
  };
}
