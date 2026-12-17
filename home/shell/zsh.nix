{ pkgs, lib, config, ... }:
{
  home.packages = with pkgs; [ ripgrep tldr sesh ];

  home.sessionPath = [ "$HOME/go/bin" ];
  home.activation.ensureGoBin = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "$HOME/go/bin"
  '';

  programs.zsh = {
    enable = true;
    oh-my-zsh = {
      enable = true;
      theme = "fino-time";
      extraConfig = ''
        zstyle ':omz:lib:*' aliases no
      '';
    };
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting = {
      enable = true;
      #  ANSI colour names, not hex: kitty owns the palette and applies it
      #  when the theme is reloaded.  "blue" is kitty's color4 (the accent
      #  used by directories), so valid commands follow the same theme slot.
      styles = {
        arg0 = "fg=blue";
        autodirectory = "fg=blue,underline";
        precommand = "fg=blue,underline";
        suffix-alias = "fg=blue,underline";
        global-alias = "fg=blue";
      };
    };
    historySubstringSearch.enable = false;

    initContent = lib.mkBefore ''
      # 在自动补全时忽略大小写
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
      # 读取密钥环境变量
      if [ -f "$HOME/.env.secret" ]; then
        source "$HOME/.env.secret"
      fi
      export GOPATH="''${GOPATH:-$HOME/go}"
      export PATH="$HOME/.cargo/bin:$PATH"
      export PATH="$HOME/.npm/bin:$PATH"
      export PATH="$HOME/.local/bin:$PATH"

      # 为 Rust bindgen 提供 Clang 库与内置头文件。
      export LIBCLANG_PATH="${pkgs.llvmPackages.libclang.lib}/lib"
      export BINDGEN_EXTRA_CLANG_ARGS="-isystem ${pkgs.llvmPackages.libclang.lib}/lib/clang/${pkgs.lib.versions.major (pkgs.lib.getVersion pkgs.clang)}/include"
    '';

    history = {
      ignoreDups = true;
      save = 10000;
      size = 10000;
    };

    profileExtra = lib.optionalString (config.home.sessionPath != [ ]) ''
      export PATH="$PATH''${PATH:+:}${
        lib.concatStringsSep ":" config.home.sessionPath
      }"
    '';

    # btop 通过 dlopen 查找 libnvidia-ml.so.1，需要驱动库目录。
    # 必须用系统当前图形驱动（/run/opengl-driver/lib），不能 pin 某个
    # nvidia_x11_beta 版本：否则 userland 与已加载内核模块版本不一致，
    # NVML 初始化会报 "Driver/library version mismatch"。
    sessionVariables = {
      LD_LIBRARY_PATH = lib.concatStringsSep ":" [
        "/run/opengl-driver/lib"
        "$LD_LIBRARY_PATH"
      ];
    };

    shellAliases = {
      vim = "nvim";
      vi = "nvim";
      v = "nvim";
      c = "clear";
      cls = "clear";
      cd = "z";
      ".." = "cd ..";
      "。。" = "cd ..";
      ls = "eza --icons=always --no-quotes";
      # 直接使用 ls，避免 eza 将 -f 和 -h 解释成文件过滤和表头。
      llf = "command ls -alf";
      l = "command ls -lh";
      tree = "eza --icons=always --tree --no-quotes";
      sl = "ls";
      open = "${pkgs.xdg-utils}/bin/xdg-open";
      icat = "${pkgs.kitty}/bin/kitty +kitten icat";
      ssh = "kitty +kitten ssh";
      du = "dua i";
      ping = "gping";
      cat = "bat --theme=dracula";
      nbs = "sudo nixos-rebuild boot -L --flake ${config.var.configDirectory}#${config.var.hostname} --show-trace";
      cnf = "cd ${config.var.configDirectory}";

      # 开发工具
      py = "python3";
      gp = ''cd "$GOPATH"'';
      gpb = ''cd "$GOPATH/bin"'';
      dk = "docker";
      dp = "docker compose";

      # Git
      gcu = "git add . && git commit -m 'Update'";
      gpl = "git pull";
      gs = "git status";
      gd = "git diff";
      gbr = "git branch";
      gaa = "git add .";
      gcm = "git commit -m";
	  gst = "git branch -vv && git status -s";
    };
  };
}
