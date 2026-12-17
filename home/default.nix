{ config, ... }:
{
  imports = [
    ./packages.nix
    ./shell
    ./scripts

    ./desktop/fcitx5
    ./desktop/gtk
    ./desktop/mime
    ./desktop/niri
    ./desktop/noctalia

    ./programs/flameshot
    ./programs/git
    ./programs/kitty
    ./programs/lazygit
    ./programs/loaf
    ./programs/neovide
    ./programs/neovim
    ./programs/wl-kbptr
    ./programs/yazi
    ./programs/zathura
    ./programs/zen

    ./services/clipferry
    ./services/udiskie
  ];

  home = {
    inherit (config.var) username;
    homeDirectory = "/home/${config.var.username}";
  };

  programs.clipferry.enable = true;
}
