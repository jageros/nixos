{ config, lib, pkgs, ... }:
let
  noctalia = lib.getExe config.programs.noctalia.package;
in {
  home.packages = [
    (pkgs.writeShellScriptBin "next-wallpaper" ''
      exec ${noctalia} msg wallpaper-next
    '')
    (pkgs.writeShellScriptBin "prev-wallpaper" ''
      exec ${noctalia} msg wallpaper-previous
    '')
    (pkgs.writeShellScriptBin "set-wallpaper" ''
      exec ${noctalia} msg panel-toggle wallpaper
    '')
  ];
}
