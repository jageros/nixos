{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    package = pkgs.neovim-unwrapped;
    defaultEditor = true;
    initLua = builtins.readFile ./config/init.lua;

    # Use the same language servers and formatters in the terminal and Neovide.
    extraPackages = with pkgs; [
      ripgrep
      lsof # live-preview.nvim checks whether the preview port is available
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
      vtsls
      tailwindcss-language-server
      emmet-language-server
      biome
      prettier
      pyrefly
      ruff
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
