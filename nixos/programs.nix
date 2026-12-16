{ pkgs, config, inputs,... }:
let 
  hostname = config.var.hostname;
  keyboardLayout = config.var.keyboardLayout;
in {
  nixpkgs.overlays = [
    inputs.neovide.overlays.default
    (_: prev: {
      # 让系统编辑器、Home Manager 和 Neovide 的测试都使用同一版 Neovim。
      inherit (inputs.neovim-nixpkgs.legacyPackages.${prev.stdenv.hostPlatform.system}) neovim-unwrapped;
      # fork 替换了源码，但沿用了 nixpkgs 原来的版本号。
      neovide = prev.neovide.overrideAttrs {
        src = inputs.neovide;
        version = (builtins.fromTOML (builtins.readFile (inputs.neovide + "/Cargo.toml"))).package.version;
      };
    })
  ];

  networking.hostName = hostname;
  console.keyMap = keyboardLayout;

  environment.variables = {
    XDG_DATA_HOME = "$HOME/.local/share";
    PASSWORD_STORE_DIR = "$HOME/.local/share/password-store";
    EDITOR = "nvim";
    TERMINAL = "kitty";
  };

  services.libinput.enable = true;
  programs.dconf.enable = true;
  programs.appimage = {
	enable = true;
	binfmt = true;
	package = pkgs.appimage-run.override  {
		extraPkgs = pkgs: [
			pkgs.libepoxy
			pkgs.gtk3
			pkgs.webkitgtk_4_1
			pkgs.wayland
			pkgs.libglvnd
		];
	};
  };
  programs.nix-ld = {
	enable = true;
	libraries = with pkgs; [

	];
  };

  # X11 ↔ Wayland 剪贴板桥
  home-manager.users."${config.var.username}".programs.clipferry.enable = true;

  # qylock 只提供登录主题，进入 Niri 后由 Noctalia 管理锁屏。
  programs.qylock = {
    enable = true;
    theme = "forest";
    sddm.enable = true;
    quickshell.enable = false;
  };

  services.geoclue2.enable = true;
  services.displayManager = {
    defaultSession = "niri";
    sddm = {
      enable = true;
      wayland = {
        enable = true;
        compositor = "weston";
      };
    };
  };

  qt.enable = true;

  services = {
    xserver = {
      xkb.layout = keyboardLayout;
      xkb.variant = "";
    };
    gnome.gnome-keyring.enable = true;
    dbus.enable = true;
    gvfs.enable = true;
    upower.enable = true;
    power-profiles-daemon.enable = true;
    udisks2.enable = true;
  };

  # Faster rebuilding
  documentation = {
    enable = true;
    doc.enable = false;
    man.enable = true;
    dev.enable = false;
    info.enable = false;
    nixos.enable = false;
  };
}
