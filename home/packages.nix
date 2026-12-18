{ pkgs, ... }:
{
  # 仅列出没有独立 Home Manager 模块的用户软件。
  home.packages = with pkgs; [
    # 浏览器、媒体和图片工具
    google-chrome
    mpv
    curtail
    optipng

    # JavaScript 与 Python
    nodejs
    pnpm
    bun
    python314
    python314Packages.pip
    python314Packages.ipython
    python314Packages.pylatexenc
    uv

    # AI 编程工具
    deepseek-harness
    codex

    # 命令行工具
    btop
    delta
    figlet
    jq
    just
    pandoc
    screen
  ];
}
