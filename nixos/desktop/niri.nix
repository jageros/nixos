{ pkgs, inputs, ... }:
{
  # 仓库的 KDL 使用了这个分支提供的窗口特效和快捷键。
  nixpkgs.overlays = [ inputs.niri.overlays.niri ];

  programs.niri = {
    enable = true;
    package = pkgs.niri-unstable;
    useNautilus = false;
  };

  environment.systemPackages = [ pkgs.slurp ];
}
