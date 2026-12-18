{ config, inputs, lib, pkgs, ... }:
let
  wallpaperFile = ../../../assets/wallpapers/working.png;
  wallpaperLocation = "noctalia/wallpapers/working.png";
  wallpaperPath = "${config.xdg.dataHome}/${wallpaperLocation}";
  stateDir = "${config.xdg.stateHome}/noctalia";
  wallpaperVersion = "${builtins.hashFile "sha256" wallpaperFile}:${wallpaperPath}";
  noctalia = lib.getExe config.programs.noctalia.package;

  # Apply this choice to existing outputs once, then allow changes in the wallpaper picker.
  applyWallpaper = pkgs.writeShellScript "noctalia-apply-wallpaper" ''
    set -eu
    stateDir=${lib.escapeShellArg stateDir}
    receipt="$stateDir/applied-declarative-wallpaper"
    wallpaperVersion=${lib.escapeShellArg wallpaperVersion}
    if [ -r "$receipt" ] && [ "$(<"$receipt")" = "$wallpaperVersion" ]; then
      exit 0
    fi

    ${noctalia} msg wallpaper-set ${lib.escapeShellArg wallpaperPath}
    ${lib.getExe' pkgs.coreutils "mkdir"} -p -- "$stateDir"
    printf '%s\n' "$wallpaperVersion" > "$receipt"
  '';
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  xdg.dataFile."${wallpaperLocation}".source = wallpaperFile;

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    settings = lib.recursiveUpdate (lib.importTOML ./settings.toml) {
      wallpaper.default.path = wallpaperPath;
    };
  };

  systemd.user.services.noctalia.Service.ExecStartPost = [ "-${applyWallpaper}" ];
}
