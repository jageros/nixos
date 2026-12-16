{ pkgs, ... }:
{
  # 桌面启动器按需加载与 Zsh 共用的环境变量，避免执行交互式插件。
  home.packages = [
    (pkgs.writeShellScriptBin "start-neovide" ''
      export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$HOME/.npm/bin''${PATH:+:$PATH}"
      if [ -r "$HOME/.env.secret" ]; then
        set -a
        . "$HOME/.env.secret"
        set +a
      fi
      exec ${pkgs.neovide}/bin/neovide "$@"
    '')
  ];
}
