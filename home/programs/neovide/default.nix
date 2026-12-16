{ config, ... }:
{
  programs.neovide = {
    enable = true;
    settings = {
      neovim-bin = "${config.programs.neovim.finalPackage}/bin/nvim";
      # Let Wayland pace frames on the current display and skip unchanged frames.
      vsync = true;
      idle = true;
      no-multigrid = false;
      maximized = false;
      theme = "dark";
      # Keep the existing font preference and provide an installed fallback.
      font = {
        size = 11;
        width = 0.5;
        normal = [ "Comic Code" "UbuntuSansMono Nerd Font Mono" ];
        hinting = "full";
        edging = "subpixelantialias";
      };
    };
  };
}
