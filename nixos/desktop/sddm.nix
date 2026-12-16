{
  # qylock 只提供登录主题，进入 Niri 后由 Noctalia 管理锁屏。
  programs.qylock = {
    enable = true;
    theme = "forest";
    sddm.enable = true;
    quickshell.enable = false;
  };

  services.displayManager = {
    defaultSession = "niri";
    sddm = {
      enable = true;
      wayland = {
        enable = true;
        compositor = "weston";
      };
    };
  };
}
