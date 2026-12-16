{ pkgs, config, inputs, ... }: {

  imports = [
    # Programs
    ../home/programs/kitty
    ../home/programs/shell
    ../home/programs/git
    ../home/programs/lazygit
    ../home/programs/flameshot
    ../home/programs/neovim
    ../home/programs/neovide
	../home/programs/atuin
	../home/programs/yazi
	../home/programs/bat
	../home/programs/wl-kbptr
	../home/programs/clipferry
	../home/programs/zen


    # Scripts
    ../home/scripts # All scripts

    # System (Desktop environment like stuff)
    ../home/system/zathura
    ../home/system/udiskie
    ../home/system/fctix5
	../home/system/mime
    ../home/system/niri/config.nix

	../themes/gtk.nix

  ];

  home = {
    inherit (config.var) username;
    homeDirectory = "/home/" + config.var.username;

    packages = with pkgs; [
      mpv # Video player
      curtail

      # Dev
      nodejs
      python314
      jq
      figlet
      just
	  uv
	  python314Packages.pip
	  python314Packages.ipython
	  python314Packages.pylatexenc

      # Utils
      optipng
      pandoc
      btop
	  delta

	  google-chrome

      # Temp
      pnpm
	  bun
      # realvnc-vnc-viewer
    ];
  };
}
