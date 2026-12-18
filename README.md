# jager 的 NixOS 配置

本仓库管理一台 `x86_64-linux` 主机 `jager-desktop`，用户为 `jager`。NixOS 与 Home Manager 通过同一份 [Flake](flake.nix) 部署。

| 项目 | 配置 |
| --- | --- |
| 硬件 | i7-12700F、64 GB DDR4、GTX 1050 Ti、Kingston NV2 4 TB |
| 引导和显卡 | UEFI、systemd-boot、NVIDIA 580 系列专有驱动 |
| 桌面 | SDDM Forest、Niri、Wayland、Noctalia 5.8.0 |
| 输入与终端 | Fcitx5、雾凇拼音、小鹤双拼、Kitty、Zsh |
| 编辑器 | Neovim 0.13.0 和定制版 Neovide，共用 Lua 配置 |
| 应用 | Zen、Loaf、Yazi、Zathura、mpv、qimgv、Flameshot |

## 开始使用

**首次安装**请按[安装指南](docs/installation.md)挂载文件系统，用实机扫描结果替换[硬件模板](hosts/jager-desktop/hardware-configuration.nix)，再执行安装。默认配置目录是 `/home/jager/.config/nixos`。

**更新已安装的系统**时，先在仓库根目录检查配置，再构建并应用。

```sh
nix flake check --no-build
sudo nixos-rebuild switch --flake .#jager-desktop
```

按 `⌘ + Enter` 打开 Kitty，`Ctrl + Alt + N` 打开 Neovide，`⌘ + 空格` 打开启动器。按 `Ctrl + Alt + E` 打开 [Loaf](home/programs/loaf/default.nix) 双栏窗口，左边是下载目录，右边是主目录。这里的 `⌘` 对应 Linux 的 `Super` 键。

- [常用快捷键](docs/shortcuts.md)涵盖工作区、窗口、截图、终端和编辑器。
- [开发环境](docs/development.md)介绍 React、TypeScript、Go、调试、格式化和 Git 冲突处理。
- [维护指南](docs/maintenance.md)说明版本更新、回退、桌面检查和个人数据的存放位置。

## 配置入口

| 目录 | 负责内容 |
| --- | --- |
| [hosts/jager-desktop/](hosts/jager-desktop/) | [系统入口](hosts/jager-desktop/configuration.nix)、[用户入口](hosts/jager-desktop/home.nix)、硬件、主机软件和[实际变量值](hosts/jager-desktop/variables.nix) |
| [nixos/](nixos/default.nix) | 系统模块入口，按 [hardware](nixos/hardware/)、[system](nixos/system/)、[desktop](nixos/desktop/)、[services](nixos/services/) 和 [packages](nixos/packages/) 分类 |
| [home/](home/default.nix) | 用户软件、[桌面设置](home/desktop/)、[应用](home/programs/)、[Shell](home/shell/)、[用户服务](home/services/) 和[脚本](home/scripts/) |
| [shared/](shared/variables.nix) | NixOS 和 Home Manager 共用的 `var` 选项声明 |
| [assets/fonts/](assets/fonts/) | [字体模块](nixos/desktop/fonts.nix)使用的本地字体 |
| [docs/](docs/) | 安装、操作、开发和维护文档 |

修改桌面时，[Niri 系统模块](nixos/desktop/niri.nix)负责选择并启用合成器，[窗口配置](home/desktop/niri/config.kdl)负责布局和按键，[特效配置](home/desktop/niri/mix.kdl)负责玻璃效果和动画参数。[Noctalia](home/desktop/noctalia/settings.toml)管理分段顶栏、Dock、壁纸、通知和锁屏。顶栏左侧显示工作区与窗口标题，右侧显示时间、资源占用、媒体频谱和设备状态。

## 许可

代码采用 [MIT 许可](LICENSE)。字体及其他第三方资源沿用各自的许可。
