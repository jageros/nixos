{ config, lib, pkgs, ... }:

let
  noctalia = lib.getExe config.programs.noctalia.package;
  menu = pkgs.writeShellScriptBin "menu" ''
    exec ${noctalia} msg panel-toggle launcher
  '';
  powermenu = pkgs.writeShellScriptBin "powermenu" ''
    exec ${noctalia} msg panel-toggle session
  '';
  lock = pkgs.writeShellScriptBin "lock" ''
    exec ${noctalia} msg session lock
  '';
in {
  home.packages = [ menu powermenu lock ];
}
