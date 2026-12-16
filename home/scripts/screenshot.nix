{ pkgs, ... }:
{
  home.packages = [
    (pkgs.writeShellScriptBin "screenshot-pin" ''
      flameshot gui -r | wl-copy -t image/png
    '')
  ];
}
