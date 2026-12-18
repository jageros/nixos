# 更新与维护

[返回首页](../README.md) · [安装指南](installation.md) · [快捷键](shortcuts.md) · [开发环境](development.md)

## 日常构建

`cnf` 进入 `~/.config/nixos`。系统和 Home Manager 共用 `jager-nixos`，在仓库根目录检查和构建即可。

```sh
git status --short
git diff --check
nix flake check --no-build
sudo nixos-rebuild build --flake .#jager-nixos
```

检查未跟踪文件时，只将需要部署的配置纳入 Git。可选以下任一应用方式。

| 目的 | 命令 |
| --- | --- |
| 临时试用，重启后仍进入原引导版本 | `sudo nixos-rebuild test --flake .#jager-nixos` |
| 立即切换并设为引导默认项 | `sudo nixos-rebuild switch --flake .#jager-nixos` |
| 下次启动时应用 | `nbs` 或 `sudo nixos-rebuild boot --flake .#jager-nixos` |
| 切回上一系统代 | `sudo nixos-rebuild switch --rollback` |

如果图形登录失败，可在 systemd-boot 菜单选择较早的可用系统代。检查 [引导设置](../nixos/system/boot.nix)、[NVIDIA 设置](../nixos/hardware/nvidia.nix) 和 [SDDM 会话](../nixos/desktop/sddm.nix)。系统回退不会撤销仓库里的编辑。

## 版本与更新

- [主机变量](../hosts/jager-nixos/variables.nix)默认关闭自动升级，开启 [Nix 定期清理](../nixos/system/nix.nix)。[登录资源限制](../nixos/system/limits.nix)和[音频参数](../nixos/hardware/audio.nix)独立管理。
- [flake.nix](../flake.nix) 用独立的 `neovim-nixpkgs` 修订固定 Neovim，用发布标签固定 Noctalia。先调整目标修订或标签，再在仓库根目录按需执行 `nix flake update neovim-nixpkgs noctalia`。更新 Niri 或 Neovide 定制分支时分别指定 `niri` 或 `neovide`。
- 检查 `git diff -- flake.nix flake.lock`，确认更新范围，再运行检查和构建。Home Manager 使用同一套系统包，Neovim 和 Neovide 的版本覆盖见 [development.nix](../nixos/packages/development.nix)。
- 编辑器运行 `:Lazy` 检查插件，`:Lazy profile` 查看加载耗时，`:checkhealth vim.lsp` 检查语言服务。Home Manager 部署的 [lazy-lock.json](../home/programs/neovim/config/lazy-lock.json) 是初始版本清单。编辑器更新产生的可写锁位于 `~/.local/state/nvim/`，需要持久复用的新版本应核对后再写回仓库。

## 桌面与显示器

```sh
niri validate
niri msg outputs
noctalia config validate ~/.config/noctalia/config.toml
systemctl --user status noctalia.service
xdg-mime query default inode/directory
fc-match 'Comic Code'
fc-match ':family=AaNLYDSYY (Non-Commercial Use)'
```

- [Niri 模块](../home/desktop/niri/default.nix)使用系统实际选用的 Niri 校验 KDL，单独部署主配置、特效、动画和声音。[Noctalia](../home/desktop/noctalia/default.nix) 随图形会话启动，首次应用主题后生成 `~/.config/niri/noctalia.kdl`。该文件在第一次启动前可以不存在。
- 更换开关窗动画时，调整 [config.kdl](../home/desktop/niri/config.kdl) 末尾的动画引用。当前使用 [ribbons.kdl](../home/desktop/niri/animations/ribbons.kdl)，其余可选动画和[音效](../home/desktop/niri/sounds/)一并部署。
- [Noctalia 顶栏](../home/desktop/noctalia/settings.toml)高 42 个逻辑像素。两组深色圆角背景的不透明度为 94%，中间透明。工作区随 Niri 动态变化，媒体和电池按实际状态显示。通知和 OSD 的背景不透明度为 88%，天气和日历卡片为 84%。
- 桌面使用 12px 普通窗口圆角和 18px 工作区动画圆角。Noctalia 根据壁纸生成主题，[GTK](../home/desktop/gtk/default.nix) 使用 adw-gtk3-dark、Fluent 图标和 Bibata 光标。剪贴板最多保存 500 条，空闲 10 分钟锁屏。
- [Kitty](../home/programs/kitty/default.nix) 使用 Comic Code、[固定配色](../home/programs/kitty/theme.conf)和[着色器](../home/programs/kitty/shaders/)。重开 Kitty 后按 `Ctrl + Shift + F6` 检查配置。Kitty、浏览器和微信共用 [Niri 的 70% 窗口不透明度与背景模糊](../home/desktop/niri/config.kdl)。Neovide 通过编辑器配置单独控制透明度。
- [Neovide](../home/programs/neovide/default.nix) 开启垂直同步和空闲按需重绘。[编辑器选项](../home/programs/neovim/config/lua/core/options.lua)使用 240 Hz 作为读取不到刷新率时的回退值，失焦定时频率为 10 Hz。活动动画随所在屏幕当前模式运行。4K 屏为 60 Hz，1080p 屏最高 240 Hz，配置不强制切换输出模式。编辑区和外框的不透明度分别为 88% 和 72%。

## 文件关联与个人数据

- [Loaf 外观](../home/programs/loaf/default.nix)使用独立的冷灰配色，窗口与面板背景的不透明度分别为 72% 和 48%。Home Manager 每次激活都会把外观合并到可写的 `~/.config/loaf/config.json`，保留会话和已有的侧栏、目录、快捷键偏好。应用配置前先关闭 Loaf，更新后重新登录，让文件选择器也加载新版本。
- `Ctrl + Alt + E` 通过 [Loaf 补丁](../nixos/desktop/loaf.patch)打开独立窗口。左侧默认按修改日期分组显示下载目录的缩略图，右侧默认以列表显示主目录和隐藏文件。已有的目录视图优先。未指定 XDG 下载目录时使用 `~/Downloads`，无法打开下载目录时只显示主目录。升级 Loaf 后需检查补丁是否仍能应用。
- [Loaf](../nixos/desktop/xdg-portal.nix) 负责目录和文件选择器。目录查询应返回 `loaf.desktop`。[Yazi](../home/programs/yazi/yazi.toml) 用 Neovim 编辑文本，用 mpv 播放音视频。其他文件按 [MIME 设置](../home/desktop/mime/default.nix) 分派。常见图片使用 qimgv，GIF 和 WebP 使用 Zen，PDF 使用 Zathura。
- [Fcitx5 模块](../home/desktop/fcitx5/default.nix)提供雾凇全拼和小鹤双拼，按 `F4` 选择方案。个人词频、设备标识和同步记录留在用户数据目录 `~/.local/share/fcitx5/rime/`，有迁移需要时单独备份。
- [Zsh](../home/shell/zsh.nix) 和 [Neovide 启动脚本](../home/scripts/launcher.nix)会在文件存在时读取 `~/.env.secret`。该文件只放在本机，使用两种 Shell 都能读取的环境变量赋值语法。
