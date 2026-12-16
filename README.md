# jager 的 NixOS 配置

## 首次安装 jager-desktop

这套 Flake 只提供 `jager-desktop`，普通用户为 `jager`。目标硬件为 i7-12700F、64 GB DDR4、GTX 1050 Ti 和 Kingston NV2 4 TB。用 UEFI 启动安装介质，把显示器接到独立显卡。

1. 在安装环境确认目标磁盘和已有数据。按实际分区方案挂载根目录到 `/mnt`、EFI 分区到 `/mnt/boot`，以及其他分区和子卷。若使用磁盘交换分区，先启用目标交换分区。以下步骤不会创建或格式化分区。
2. 在仓库根目录执行以下命令。仓库中的硬件配置是模板，使用 `nixos`、`ESP` 卷标和 `root`、`home`、`nix` 子卷。将模板替换为本机扫描结果，核对挂载点、UUID 和交换设备。

   ```sh
   lsblk -f
   findmnt -R /mnt
   sudo nixos-generate-config --root /mnt --show-hardware-config > hardware-configuration.nix.tmp &&
     mv hardware-configuration.nix.tmp hosts/home-desktop/hardware-configuration.nix
   cat hosts/home-desktop/hardware-configuration.nix
   ```

3. 确认配置后安装。若在 Git 仓库中使用 `.#jager-desktop`，先确认 `flake.nix`、`flake.lock`、各模块及其引用的配置和资源文件都已被 Git 跟踪。安装成功后，在重启前设置普通用户密码。仓库不包含默认密码。

   ```sh
   sudo nixos-install --flake .#jager-desktop
   sudo nixos-enter --root /mnt -c 'passwd jager'
   ```

4. 保留包含实机硬件配置的仓库副本，放在新系统的 `/home/jager/.config/nixos` 下，并确保 `jager` 可写。登录后用 `nvidia-smi` 确认 GTX 1050 Ti 正在使用 580 系列驱动，用 `systemctl --failed` 检查系统服务。Git 提交邮箱请单独配置。

## Niri + Noctalia

SDDM 使用 Forest 登录主题。登录后由 Niri 管理 Wayland 窗口，[Noctalia 5.8.0](https://github.com/noctalia-dev/noctalia/releases/tag/v5.8.0) 随图形会话自动启动，提供状态栏、应用启动器、通知、剪贴板、壁纸、锁屏和电源菜单。Noctalia 最多保留 500 条剪贴板历史，空闲 10 分钟后自动锁屏。

显示器使用自动检测的模式。Niri 在打开或关闭窗口、切换焦点和工作区时播放音效。键盘按键音未启用。

| 快捷键 | 操作 |
| --- | --- |
| Super + Enter | 打开 Kitty |
| Super + E | 打开 Loaf 文件管理器 |
| Super + F | 打开默认浏览器 Zen |
| Super + N | 打开 Neovide，进入 code 工作区 |
| Super + 空格 | 打开 Noctalia 应用启动器 |
| Super + A 或轻按 Alt | 控制中心 |
| Alt + P | 剪贴板历史 |
| Super + S | 选择壁纸 |
| Super + Alt + ← / → | 上一张或下一张壁纸 |
| Super + L | 锁屏 |
| Super + X | 电源菜单 |
| Super + K | 用 wl-kbptr 的字母标签定位并左键点击 |
| Alt + K | 用网格定位并左键点击 |
| Alt + C | 用字母标签定位并右键点击 |
| Super + J / U | 用 wlrctl 上下滚动 |

Home Manager 将 `home/system/niri/niri/` 中的静态配置部署到 `~/.config/niri/`，将 `home/programs/noctalia/settings.toml` 作为 `~/.config/noctalia/config.toml` 的默认配置。Noctalia 会在应用主题时生成 `~/.config/niri/noctalia.kdl`，首次启动时允许该文件不存在。

登录后可以检查配置和服务状态。

```sh
niri validate
noctalia config validate ~/.config/noctalia/config.toml
systemctl --user status noctalia.service
```

## Kitty 与 Zsh

按 `Super + Enter` 打开 Kitty，默认进入 Zsh。Kitty 管理终端窗口、标签页和滚动历史，Zsh 负责执行命令、补全和语法高亮。系统的 `TERMINAL` 环境变量指向 `kitty`。

终端配置在 [home/programs/kitty/default.nix](home/programs/kitty/default.nix)，命令行配置在 [home/programs/shell/zsh.nix](home/programs/shell/zsh.nix)。

[字体模块](nixos/fonts.nix) 从仓库里的 `coco.zip` 安装 Comic Code，从本地 TTF 安装 `AaNLYDSYY (Non-Commercial Use)`。Kitty 使用 Comic Code。Home Manager 把[配色文件](home/programs/kitty/theme.conf)部署到 `~/.config/kitty/current-theme.conf`，把[光标和背景特效](home/programs/kitty/shaders/)部署到 `~/.config/kitty/shaders/`。Kitty 使用固定配色，Noctalia 的壁纸配色同步到 Niri、GTK 和 Qt。

重建后可用 `fc-match 'Comic Code'` 和 `fc-match ':family=AaNLYDSYY (Non-Commercial Use)'` 检查字体匹配。重开 Kitty 后按 `Ctrl + Shift + F6` 检查加载的配置和着色器选项。

## 中文输入

Fcitx5 在 Wayland 下使用 Rime 和 FluentDark 候选窗主题。[输入法模块](home/system/fctix5/default.nix) 随系统提供雾凇拼音和小鹤双拼。切换到 Rime 后按 `F4` 选择方案。已有用户配置可能覆盖系统默认值。

[历史备份](home/system/fctix5/rime/RESTORE.md)中的个人词频、设备信息和上次选择的方案不会自动写入用户目录。全新安装无需手动恢复整份备份。迁移个人数据前先备份 `~/.local/share/fcitx5/rime/`。

## 文件打开方式与 Git 工具

- 按 `Super + E` 或通过 `xdg-open` 打开目录时使用 Loaf。[XDG 文件选择器](nixos/xdg-portal.nix)也由 Loaf 提供。登录后运行 `xdg-mime query default inode/directory`，预期返回 `loaf.desktop`。
- [Yazi](home/programs/yazi/yazi.toml) 用 Neovim 编辑文本，用 mpv 播放音视频。图片和其他未单独指定的文件交给 `xdg-open`，按 [MIME 关联](home/system/mime/default.nix) 打开。常见图片使用 qimgv，GIF 和 WebP 使用 Zen，PDF 使用 Zathura。Yazi 的运行环境还包含 ExifTool、MediaInfo 和 unar。
- [Git 别名](home/programs/git/default.nix)中，`git af` 用 fzf 多选文件并暂存，`git df` 用 fzf 选择提交并查看差异，`git edit-unmerged` 用 Neovim 打开尚未解决冲突的文件。
- 可选的 `aicommits-cn` 和 `aicommits-en` 使用固定版本的 [aicommits](home/scripts/system/default.nix) 生成中文或英文提交信息。首次使用前运行 `aicommits setup` 配置服务。调用时会将暂存的变更交给所选模型，先用 `git diff --cached` 检查内容。仓库不提供密钥。

## Neovim 与 Neovide

[Neovim 0.13.0](https://github.com/neovim/neovim/releases/tag/v0.13.0) 与 Neovide 共用 `home/programs/neovim/config/` 下的 Lua 配置。Neovide 继续使用仓库原有的定制分支，启动时直接调用 Home Manager 生成的 Neovim。Darcula 主题分别控制编辑区和边框的透明度，Niri 负责背景模糊。

这些文件是本机配置的快照。修改仓库中的文件并重建系统即可部署，不会从 Mac 自动同步。Home Manager 管理配置文件，Neovim 将撤销记录和插件锁的可写副本存放在 `~/.local/state/nvim/`。首次启动需要联网，lazy.nvim 会依照 `lazy-lock.json` 安装锁定的 75 个插件，Tree-sitter 管理器会按配置准备解析器。语言服务器、格式化工具和 Delve 由 Nix 提供。

| Linux 快捷键 | 功能 |
| --- | --- |
| Ctrl + Shift + S | 保存 |
| Ctrl + Shift + T | 文件树 |
| Ctrl + Shift + O | 查找项目文件 |
| Ctrl + Shift + G | 搜索项目内容 |
| Ctrl + Shift + L | 格式化 |
| F12 | 打开或隐藏浮动终端 |

终端截获组合键时，可以先按 F2 再按对应字母，例如 F2 后按 s 保存。使用 `nvim --version` 核对版本，在编辑器中运行 `:Lazy` 和 `:checkhealth vim.lsp` 检查插件及语言服务。

`flake.nix` 用独立的 `neovim-nixpkgs` 修订固定 Neovim，用发布标签固定 Noctalia。升级时先修改对应的修订或标签，再运行 `nix flake update neovim-nixpkgs noctalia`，无需更新系统的 `nixpkgs`。

## 桌面预览

以下截图来自原始配置，仅供参考。

<div align="center">
  <img src="fastfetch.png" alt="fastfetch preview" width="600"/>
  <br/>
  <em>niri + Noctalia Shell + Zen Browser</em>
</div>

<br/>

|                     |                                                                                                                     |
| ------------------- | ------------------------------------------------------------------------------------------------------------------- |
| **Window Manager**  | [niri](https://github.com/YaLTeR/niri) — scrollable-tiling Wayland compositor                                       |
| **Desktop Shell**   | [Noctalia](https://github.com/noctalia-dev/noctalia) |
| **Browser**         | [Zen Browser](https://zen-browser.app/) (default) + Google Chrome |
| **Code Editor**     | [Neovim](https://neovim.io/) + [Neovide](https://neovide.dev/) (GUI)                                                |
| **Terminal**        | [Kitty](https://sw.kovidgoyal.net/kitty/) |
| **Login Shell**     | Zsh + [oh-my-posh](https://ohmyposh.dev) |
| **Display Manager** | SDDM (Wayland) + qylock Forest |
| **Lockscreen**      | Noctalia |
| **Launcher**        | Noctalia |
| **File Manager**    | Loaf (directories and file chooser) + Yazi (terminal) |
| **PDF Reader**      | Zathura                                                                                                             |
| **Theme System**    | Noctalia wallpaper colors + GTK / Qt |
| **Input Method**    | Fcitx5 + Rime Ice (全拼 / 小鹤双拼) + FluentDark |
| **Network**         | NetworkManager (DHCP)                                                                                                 |

---

## 📁 Directory Structure

```
~/.config/nixos/
├── core/                      # Entry-point module imports
│   ├── nixos.nix              #   System-level module imports (audio, bluetooth, docker, niri, etc.)
│   ├── home.nix               #   User-level (home-manager) module imports (programs, scripts, system)
│   └── fhs.nix                #   FHS compatibility (disabled)
│
├── nixos/                     # System-level NixOS modules
│   ├── audio.nix              #   PipeWire + WirePlumber (low-latency, Bluetooth codecs)
│   ├── auto-upgrade.nix       #   Auto-upgrade (disabled)
│   ├── bluetooth.nix          #   Bluetooth service
│   ├── docker.nix             #   Docker daemon
│   ├── fonts.nix              #   Font packages
│   ├── home-manager.nix       #   Home-manager integration
│   ├── network-manager.nix    #   NetworkManager
│   ├── nix.nix                #   Nix daemon settings (garbage collector, flakes)
│   ├── nvidia.nix             #   NVIDIA GPU configuration
│   ├── programs.nix           #   SDDM, qylock, ClipFerry and AppImage
│   ├── systemd-boot.nix       #   Boot loader
│   ├── timezone.nix           #   Timezone / locale
│   ├── users.nix              #   User accounts
│   ├── utils.nix              #   Utility packages (curl, wget, git, etc.)
│   ├── variables-config.nix   #   Variables abstraction (var.* module)
│   └── xdg-portal.nix         #   XDG Desktop Portal and Loaf file chooser
│
├── home/                      # Home-manager user-level config
│   ├── programs/              #   Application-specific configs
│   │   ├── atuin/             #     Shell history search
│   │   ├── bat/               #     bat (cat with syntax highlighting)
│   │   ├── clipferry/         #     X11 and Wayland clipboard bridge
│   │   ├── flameshot/         #     Screenshot tool
│   │   ├── git/               #     Git configuration
│   │   ├── kitty/             #     Kitty terminal, static palette and shaders
│   │   ├── lazygit/           #     Git TUI
│   │   ├── matugen/           #     Material You color generator (dynamic theming)
│   │   ├── mydumper/          #     Optional package definition
│   │   ├── neovide/           #     Neovim GUI client
│   │   ├── neovim/            #     Neovim, Lua settings, plugin lock and language tools
│   │   ├── noctalia/          #     Noctalia v5 settings
│   │   ├── shell/             #     Zsh + oh-my-posh + fzf + zoxide + eza
│   │   ├── wl-kbptr/          #     Wayland keyboard-driven mouse pointer
│   │   ├── yazi/              #     Terminal file manager
│   │   └── zen/               #     Default browser
│   │
│   ├── scripts/               #   Custom scripts
│   │   ├── nerdfont-fzf/      #     Nerd Font picker via fzf
│   │   ├── notification/      #     Notification scripts
│   │   ├── swww/              #     Noctalia wallpaper commands
│   │   ├── system/            #     System utility scripts
│   │   └── default.nix        #     Script aggregator
│   │
│   ├── sources/               #   Config files / assets
│   │   ├── fonts/             #     Local fonts including Comic Code and AaNLYDSYY
│   │   ├── anniversaries.json #     Calendar backup, not deployed
│   │   ├── bluetooth-lowlatency.conf
│   │   ├── 51-bluez-codec.conf
│   │   └── 10-lowlatency.conf
│   │
│   └── system/                #   Desktop environment configs
│       ├── dae/               #     Dae proxy routing service (disabled)
│       ├── fctix5/            #     Fcitx5, Rime Ice, Flypy and FluentDark
│       ├── mime/              #     Default apps for directories, text, links, images and PDFs
│       ├── niri/              #     Niri session, KDL and Noctalia service
│       ├── udiskie/           #     Auto-mount USB drives
│       └── zathura/           #     Zathura PDF reader
│
├── hosts/                     # Host-specific configurations
│   └── home-desktop/          #   jager-desktop (Intel + GTX 1050 Ti)
│       ├── configuration.nix  #     System config
│       ├── home.nix           #     Home Manager config
│       ├── hardware-configuration.nix
│       ├── variables.nix      #     Host variables
│       └── pkg.nix            #     Extra packages
│
├── themes/                    # Theme system
│   ├── var/                   #   Manual theme variables
│   │   └── 2025.nix           #     Reserved theme settings
│   └── gtk.nix                #   GTK theme, icons and cursor via Home Manager
│
├── flake.nix                  # Flake inputs & outputs (niri, zen-browser, noctalia, qylock, etc.)
├── flake.lock                 # Locked flake inputs
├── fastfetch.png              # Preview: terminal + fastfetch + shell
├── LICENSE                    # MIT License
└── README.md                  # This file
```

---

## 🧩 Software Stack

### Desktop Environment

| Component           | Software                                                                              | Notes                                                                                                               |
| ------------------- | ------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| **Compositor / WM** | [niri](https://github.com/YaLTeR/niri)                                                | Scrollable-tiling Wayland compositor. GPU-accelerated, dynamically tiling windows in a scrolling column layout.     |
| **Shell** | [Noctalia](https://github.com/noctalia-dev/noctalia) | Starts with the Niri session via a systemd user service. |
| **Lockscreen** | Noctalia | Super + L or 10 minutes of inactivity. |
| **Launcher** | Noctalia | Super + Space opens the launcher. |
| **Notifications** | Noctalia | Receives desktop notifications from applications and `notify-send`. |
| **Display Manager** | SDDM (Wayland) + [qylock](https://github.com/Darkkal44/qylock) | Forest theme on the login screen. |
| **Screenshot** | Flameshot | Region capture and annotation. |
| **Clipboard** | Noctalia + wl-clipboard + ClipFerry | Alt + P opens history. ClipFerry bridges X11 and Wayland. |
| **Keyboard mouse control** | wl-kbptr + wlrctl | Use letter labels or a grid to click, and Super + J / U to scroll. |
| **Screen recording** | wf-recorder + FFmpeg | Record the screen from the terminal and convert the resulting video. |

### Applications

| Category           | Software                                            | Notes                                                                   |
| ------------------ | --------------------------------------------------- | ----------------------------------------------------------------------- |
| **Browser**        | [Zen Browser](https://zen-browser.app/)             | Super + F opens Zen. Default for HTTP, HTTPS and HTML. |
|                    | Google Chrome                                       | Secondary browser.                                                      |
| **Code Editor**    | [Neovim](https://neovim.io/)                        | Primary editor for text and source code.                                |
|                    | [Neovide](https://neovide.dev/)                     | Neovim GUI client with smooth animations.                               |
| **Terminal**       | [Kitty](https://sw.kovidgoyal.net/kitty/)           | Super + Enter opens Kitty with Zsh.                                    |
| **File Manager**   | Loaf                                                | Super + E, directory links and the XDG file chooser. |
|                    | [Yazi](https://yazi-rs.github.io/)                  | Terminal file manager (TUI, vim-like keybindings).                      |
| **PDF**            | Zathura                                             | Minimal PDF reader with vim keys.                                       |
| **Image Viewer**   | qimgv                                               | Zen handles GIF and WebP. |
| **Media**          | mpv                                                 | Yazi uses mpv for audio and video playback. |
| **System Info**    | Fastfetch                                           | Run `fastfetch` in Kitty to see hardware and OS details. |
| **System Monitor** | btop                                                | Terminal resource monitor.                                              |
| **Git GUI**        | [lazygit](https://github.com/jesseduffield/lazygit) | Terminal Git UI.                                                        |
| **Shell Search**   | [atuin](https://atuin.sh/)                          | Shell history with search and sync.                                     |
| **Font Viewer**    | (nerdfont-fzf script)                               | Browse & preview Nerd Fonts via fzf.                                    |

### Shell (Zsh)

| Plugin/Feature              | Purpose                                    |
| --------------------------- | ------------------------------------------ |
| **oh-my-posh**              | Prompt theming (custom JSON theme)         |
| **zoxide**                  | Smart `cd` — `z` jumps to directories      |
| **eza**                     | Modern `ls` replacement with icons         |
| **fzf**                     | Fuzzy finder for Zsh and Git aliases |
| **bat**                     | Syntax-highlighted `cat` replacement       |
| **ripgrep**                 | Blazing-fast `grep` replacement            |
| **zsh-autosuggestion**      | Command history autocomplete               |
| **zsh-syntax-highlighting** | Real-time syntax coloring                  |

### Input Method (Fcitx5)

| Component              | Purpose                                         |
| ---------------------- | ----------------------------------------------- |
| **Fcitx5**             | Input method framework                          |
| **Rime** (fcitx5-rime) | Rime Ice with full Pinyin and Flypy (小鹤双拼) |
| **FluentDark**         | Dark candidate window for the Fcitx5 Classic UI |
| **Wayland frontend**   | Native Wayland support enabled                  |

### Network & Proxy

| Component          | Purpose                                                          |
| ------------------ | ---------------------------------------------------------------- |
| **Dae**            | Disabled until a SOCKS proxy is available at 127.0.0.1:7890 |
| **NetworkManager** | Standard network management                                      |

### Audio

| Component              | Purpose                                                        |
| ---------------------- | -------------------------------------------------------------- |
| **PipeWire**           | Modern audio server (replaces PulseAudio)                      |
| **WirePlumber**        | Session/policy manager                                         |
| **Low-latency config** | 128 quantum / 48kHz, optimized for Bluetooth A2DP (AAC/SBC-XQ) |

### Theme System

| Component            | Purpose                                                                             |
| -------------------- | ----------------------------------------------------------------------------------- |
| **Noctalia** | Generates colors from the wallpaper for the shell, Niri, GTK and Qt. |
| **Home Manager** | Manages the GTK theme, cursor and icons in `themes/gtk.nix`. |

### Development Tools

| Tool            | Purpose                                |
| --------------- | -------------------------------------- |
| **Python 3.14** | + pip, ipython, pylatexenc             |
| **Node.js**     | JavaScript runtime                     |
| **pnpm**        | Fast Node.js package manager           |
| **Rye**         | Python project manager                 |
| **Uv**          | Fast Python package installer          |
| **Just**        | Command runner (like Make, but better) |
| **Go**          | (via `$HOME/go/bin` in PATH)           |
| **Rust**        | (via `$HOME/.cargo/bin` in PATH)       |

---

## 🛠️ Useful Commands

```sh
# Rebuild the system and its integrated Home Manager configuration
sudo nixos-rebuild switch --flake ~/.config/nixos#jager-desktop

# Build for the next boot
nbs

# Quick navigation
cnf   # alias: cd ~/.config/nixos

# Fastfetch preview
fastfetch

# Apply theme colors (matugen)
matugen image ~/wallpaper.png
```

---

## 📜 License

MIT — originally forked from [Nixy](https://github.com/anotherhadi/nixy), extensively customized.
