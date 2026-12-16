{ lib, pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    package = pkgs.neovim-unwrapped;
    defaultEditor = true;
    initLua = builtins.readFile ./config/init.lua;

    # Use the same language servers and formatters in the terminal and Neovide.
    extraPackages = with pkgs; [
      ripgrep
      bash-language-server
      vscode-langservers-extracted
      dockerfile-language-server
      yaml-language-server
      lua-language-server
      gopls
      golangci-lint-langserver
      golangci-lint
      gotools
      gofumpt
      delve
      typescript
      typescript-language-server
      vtsls
      vue-language-server
      prettier
      pyrefly
      ruff
    ];

    extraWrapperArgs = [
      "--set" "LIBSQLITE" "${lib.getLib pkgs.sqlite}/lib/libsqlite3.so"
      "--set" "NVIM_VUE_LANGUAGE_SERVER" "${pkgs.vue-language-server}/lib/language-tools/packages/language-server"
    ];
  };

  xdg.configFile = {
    "nvim/lua".source = ./config/lua;
    "nvim/after".source = ./config/after;
    "nvim/colors".source = ./config/colors;
    "nvim/ftplugin".source = ./config/ftplugin;
    "nvim/lazy-lock.json".source = ./config/lazy-lock.json;
  };
}
