{ config, lib, pkgs, ... }:
let
  # Loaf 把会话、目录视图和外观都存成字符串，会在运行时改写 config.json。
  appearance = pkgs.writeText "loaf-appearance.json" (builtins.toJSON {
    themeMode = "dark";
    accentName = "wallpaper";
    wallpaperPaletteSource = "loaf";
    # 由 Niri 统一处理窗口透明度，面板只在窗口底色上混合。
    backgroundOpacity = "1.0";
    panelOpacity = "0.48";
    lowPower = "off";
    showBackgroundShapes = "false";
    cornerRadius = "12";
    showOutlines = "true";
    outlineIntensity = "80";
    iconSource = "phosphor";
    phosphorWeight = "light";
    iconColorMode = "none";
    showThumbnails = "true";
    thumbnailShape = "square";
    pathBarMode = "chips";
    toolbarOperations = "hidden";
    showNewTabButton = "false";
    showNewWindowButton = "false";
  });

  configure = pkgs.writeShellScript "configure-loaf" ''
    set -eu
    root=${lib.escapeShellArg config.xdg.configHome}
    dir="$root/loaf"
    file="$dir/config.json"
    mkdir -p "$dir"

    # 和 Loaf 的 XDG 回退路径一致，尊重已配置的本地化下载目录。
    if ! ${pkgs.gnugrep}/bin/grep -qs '^XDG_DOWNLOAD_DIR=' "$root/user-dirs.dirs"; then
      mkdir -p "$HOME/Downloads"
    fi

    # 在同一目录原子替换。保留已有侧栏、快捷键、历史和每个目录的视图。
    tmp=$(mktemp "$dir/.config.XXXXXX")
    trap 'rm -f "$tmp"' EXIT
    input="$file"
    if [ ! -e "$file" ]; then
      input=/dev/null
    fi
    ${pkgs.jq}/bin/jq -es --slurpfile appearance ${appearance} '
      if length == 0 then {}
      elif length == 1 and (.[0] | type) == "object" then .[0]
      else error("Invalid Loaf config.json") end
      | .placesConfig //= ({
          order: ["pc", "home", "DOCUMENTS", "DOWNLOAD", "PICTURES", "MUSIC", "PROJECTS", "GAMES"],
          hidden: ["recent", "starred", "DESKTOP", "VIDEOS"]
        } | tojson)
      | . + $appearance[0]
    ' "$input" > "$tmp"
    mv "$tmp" "$file"
  '';
in
{
  home.activation.loaf = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run ${configure}
  '';

  xdg.configFile."loaf/colors.json".text = builtins.toJSON {
    background = "#09090b";
    surface_container_lowest = "#0c0c0e";
    surface_container_low = "#111114";
    surface_container = "#18181b";
    surface_container_high = "#29292c";
    surface_container_highest = "#343439";
    primary = "#c9cdd9";
    on_primary = "#15161b";
    primary_container = "#434753";
    on_primary_container = "#e1e5ef";
    secondary_container = "#434753";
    on_secondary_container = "#e1e5ef";
    tertiary_container = "#454853";
    on_surface = "#e2e2e6";
    on_surface_variant = "#bdbec6";
    outline = "#93949e";
    outline_variant = "#48484e";
  };
}
