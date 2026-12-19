{ pkgs, ... }:
let
  # nixpkgs 将雾凇的 default.yaml 改名为 rime_ice_suggestion.yaml。
  # 在共享数据目录提供默认方案，用户目录中的词频、短语和自定义补丁仍可独立修改。
  rimeDefaults = pkgs.linkFarm "rime-ice-defaults" {
    "share/rime-data/default.yaml" = pkgs.writeText "default.yaml" ''
      __include: rime_ice_suggestion:/
      schema_list:
        - schema: rime_ice
        - schema: double_pinyin_flypy
    '';
    "share/rime-data/melt_eng.custom.yaml" = ./rime/melt_eng.custom.yaml;
    "share/rime-data/radical_pinyin.custom.yaml" = ./rime/radical_pinyin.custom.yaml;
    "share/rime-data/custom_phrase_double.txt" = ./rime/custom_phrase_double.txt;
  };

  # Replace the toggle keys in Fcitx5's writable config before the daemon starts.
  configureShortcuts = pkgs.writeShellScript "fcitx5-configure-shortcuts" ''
    set -eu
    umask 077
    config_dir="''${XDG_CONFIG_HOME:-$HOME/.config}/fcitx5"
    ${pkgs.coreutils}/bin/mkdir -p "$config_dir"
    config_file="$config_dir/config"

    # Fcitx5 uses the text before '=' as the key, including trailing spaces.
    exec ${pkgs.crudini}/bin/crudini --ini-options=nospace \
      --set "$config_file" Hotkey AltTriggerKeys "" \
      --del "$config_file" Hotkey/AltTriggerKeys \
      --del "$config_file" Hotkey/TriggerKeys \
      --set "$config_file" Hotkey/TriggerKeys 0 Control+space
  '';
in {
  xdg.configFile = {
    "fcitx5/profile" = {
      source = ./profile;
      force = true;
    };
    "fcitx5/conf/classicui.conf".source = ./classicui.conf;
  };

  systemd.user.services.fcitx5-daemon.Service.ExecStartPre = "-${configureShortcuts}";

  i18n.inputMethod = {
    type = "fcitx5";
    enable = true;
    fcitx5.waylandFrontend = true;
    # fcitx5-with-addons 自带配置工具，只保留独立界面。
    fcitx5.fcitx5-with-addons = pkgs.qt6Packages.fcitx5-with-addons.override {
      fcitx5-configtool = pkgs.qt6Packages.fcitx5-configtool.override { kcmSupport = false; };
    };
    fcitx5.addons = with pkgs; [
      (fcitx5-rime.override { rimeDataPkgs = [ rime-ice rimeDefaults ]; })
      qt6Packages.fcitx5-chinese-addons
      fcitx5-gtk
      # 沿用 FluentDark 的半透明面板、模糊和阴影，只调整文字与选中项。
      (fcitx5-fluent.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          substituteInPlace FluentDark/theme.conf \
            --replace-fail 'NormalColor=#cccccc' 'NormalColor=#D6DEE9' \
            --replace-fail 'HighlightCandidateColor=#dddddd' 'HighlightCandidateColor=#90C1FF' \
            --replace-fail 'HighlightColor=#dddddd' 'HighlightColor=#90C1FF' \
            --replace-fail 'Color=#ffffff10' 'Color=#90C1FF18'
        '';
      }))
    ];
  };
}
