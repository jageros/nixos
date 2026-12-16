{ inputs, lib, osConfig, pkgs, ... }:
let
  # 用登录会话实际使用的 Niri 校验主文件及其 include。
  niriConfig = pkgs.runCommand "niri-config" { } ''
    mkdir -p "$out"
    cp -r ${./niri}/{config.kdl,mix.kdl,animations,sounds} "$out/"
    ${lib.getExe osConfig.programs.niri.package} validate --config "$out/config.kdl"
  '';
in {
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    settings = ../../programs/noctalia/settings.toml;
  };

  # 单独链接静态文件，保留可写的 ~/.config/niri 供 Noctalia 生成 noctalia.kdl。
  xdg.configFile = {
    "niri/config.kdl".source = "${niriConfig}/config.kdl";
    "niri/mix.kdl".source = "${niriConfig}/mix.kdl";
    "niri/animations".source = "${niriConfig}/animations";
    "niri/sounds".source = "${niriConfig}/sounds";
  };
}
