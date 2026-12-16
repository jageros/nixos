{ pkgs, config, inputs,... }:
let
  # sqlit-tui 的 MySQL/MariaDB 适配器 import 的是 pymysql，而 nixpkgs 里的 sqlit-tui
  # 只带了 mysql-connector-python（sqlit 视其为“旧驱动”）。必须把 pymysql 加进
  # sqlit 自己的 python 环境；单独装 python314Packages.pymysql 对它是不可见的
  # （sqlit 的 wrapper 自带 site-packages 列表并设了 PYTHONNOUSERSITE=1）。
  mySqlitTui = pkgs.sqlit-tui.overridePythonAttrs (old: {
    dependencies = (old.dependencies or [ ]) ++ [ pkgs.python3Packages.pymysql ];
  });
in {
  environment.systemPackages = with pkgs; [
    fd
    bc
    gcc
	pkg-config
    git-ignore
    wget
    curl
	gnumake
    zip
	unzip
	cmake
	dua
	gping
	openssl
	xclip
	font-manager
    wl-clipboard
    brightnessctl
	glib
	cava
	# image viewer
	qimgv
	# qt
	adwaita-qt6
	adwaita-qt
	adwaita-icon-theme
	# gtk
	nwg-look
	# tools
	busybox
	# net proxy
    dae
	# 临时编译不了
	# clash-verge-rev
	# wallerpaper
	# inputs.swww.packages.${pkgs.stdenv.hostPlatform.system}.swww
	# office
	libreoffice

	# music
	# spotube
	# spotify

	# niri need
	# xwayland-satellite
	inputs.xwayland-satellite.packages.${pkgs.stdenv.hostPlatform.system}.default

	# keyboard control cursor
	wl-kbptr
	wlrctl

	# chat
	# wechat-uos
	wechat
	telegram-desktop
	feishu
	# soc
	discord

	# display recording
	wf-recorder
	# mp4 压缩
	ffmpeg

	# Display and theme utilities
	ddcutil
	matugen
	cairo

	# ---dev---
	# editor
	# zed-editor
	protobuf
	# cli http request
	xh
	# manager docker in term
	oxker
	# neovim need
	neovim
	tree-sitter
	prettierd
	stylua
	lldb_20
	# mysql cli tools
	mySqlitTui
	# mysql backup tools
	mydumper
	# (callPackage ../home/programs/mydumper/default.nix {})

	rustup
	# ---dev---

	# sql cli tools
	# 临时编译不了
	# rainfrog

	# Chinese calendar viewer
	inputs.ccal.packages.${pkgs.stdenv.hostPlatform.system}.default

	# go
	go_1_27
	
	# fetch
	fastfetch

	# niri sticky windows
	inputs.nsticky.packages.${pkgs.stdenv.hostPlatform.system}.nsticky

	# codex deps
	bubblewrap
	
	# remote control — 1.5.5 本地源码构建（drm/drm-wake），定义见 home/system/rustdesk/
	# 包内已自带 xdotool 的 LD_LIBRARY_PATH 包装和 DRM 依赖，见 home/system/rustdesk/default.nix
	# pkgs.rustdesk-drm

	# nix cli tools
	nh
  ];
}
