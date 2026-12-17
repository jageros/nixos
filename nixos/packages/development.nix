{ pkgs, inputs, ... }:
let
  # 开发工具链仅安装 1.27.5，沿用 Nixpkgs 的 Go 构建和补丁。
  goToolchain = pkgs.go_1_27.overrideAttrs (final: _: {
    version = "1.27.5";
    src = pkgs.fetchurl {
      url = "https://go.dev/dl/go${final.version}.src.tar.gz";
      hash = "sha256-cri6xmlmaxpycG8HA7q/iTbzFhg6/UzcR5rbKlmzR3k=";
    };
  });

  # sqlit 的 Python 环境需要直接包含 MySQL/MariaDB 适配器使用的 pymysql。
  mySqlitTui = pkgs.sqlit-tui.overridePythonAttrs (old: {
    dependencies = (old.dependencies or [ ]) ++ [ pkgs.python3Packages.pymysql ];
  });
in {
  nixpkgs.overlays = [
    inputs.neovide.overlays.default
    (_: prev: {
      # 让系统编辑器、Home Manager 和 Neovide 使用同一版 Neovim。
      inherit (inputs.neovim-nixpkgs.legacyPackages.${prev.stdenv.hostPlatform.system}) neovim-unwrapped neovim wrapNeovimUnstable;
      # 定制分支沿用了 nixpkgs 的版本号，实际版本取自 Cargo.toml。
      neovide = prev.neovide.overrideAttrs {
        src = inputs.neovide;
        checkFlags = [ "--skip" "bridge::session::tests::failed_restart_clears_exitreason_on_surviving_server" ];
        version = (builtins.fromTOML (builtins.readFile (inputs.neovide + "/Cargo.toml"))).package.version;
      };
    })
  ];

  environment.systemPackages = with pkgs; [
    # 构建工具和语言环境
    gcc
    pkg-config
    gnumake
    cmake
    protobuf
    rustup
    goToolchain

    # 编辑器、调试与开发工具
    neovim
    tree-sitter
    stylua
    lldb_20
    git-ignore
    xh
    oxker
    bubblewrap

    # 数据库
    mySqlitTui
    mydumper
  ];
}
