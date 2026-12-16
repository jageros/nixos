# 安装 jager-desktop

[返回首页](../README.md) · [日常维护](maintenance.md)

## 1. 准备磁盘和配置

用 UEFI 启动安装介质，将显示器接到 GTX 1050 Ti。先确认目标磁盘和需要保留的数据。将根目录挂载到 `/mnt`，EFI 分区挂载到 `/mnt/boot`，再挂载其余分区和子卷。如果有磁盘交换分区，先启用。以下命令不会分区或格式化。

在仓库根目录检查挂载情况。

```sh
lsblk -f
findmnt -R /mnt
swapon --show
```

[仓库中的硬件配置](../hosts/jager-desktop/hardware-configuration.nix)是安装模板，预设 `nixos`、`ESP` 卷标和 Btrfs 的 `root`、`home`、`nix` 子卷。第一次安装时按实际挂载情况生成配置。若已有实机配置，先比较两份内容，保留需要的手工设置。

```sh
sudo nixos-generate-config --root /mnt --show-hardware-config > hardware-configuration.nix.tmp &&
  mv hardware-configuration.nix.tmp hosts/jager-desktop/hardware-configuration.nix
cat hosts/jager-desktop/hardware-configuration.nix
```

核对文件系统、UUID、EFI 挂载点、交换设备和必要的内核模块。[主机入口](../hosts/jager-desktop/configuration.nix)另行加载 NVIDIA 配置和 Intel 微码。

## 2. 检查并安装

Git 工作区中的 Flake 需要能读取新增模块和资源。用 `git status --short` 检查未跟踪文件，确保所有需要部署的文件都已纳入 Git。

```sh
nix flake check --no-build
sudo nixos-install --flake .#jager-desktop
```

安装成功后，重启前为普通用户设置密码。仓库没有预设登录密码。

```sh
sudo nixos-enter --root /mnt -c 'passwd jager'
```

## 3. 首次登录

保留包含实机硬件配置的仓库副本，放到新系统的 `/home/jager/.config/nixos` 并确保用户 `jager` 可写。Zsh 的 `cnf` 和 `nbs` 使用[主机变量](../hosts/jager-desktop/variables.nix)中的这个位置。Git 提交邮箱需要单独设置。

登录 Niri 后按 `Super + Enter` 打开 Kitty，检查显卡驱动、实际显示模式和失败的服务。

```sh
nvidia-smi
niri msg outputs
systemctl --failed
systemctl --user --failed
```

显卡配置选用 [NVIDIA legacy_580](../nixos/hardware/nvidia.nix)。Niri 自动检测显示模式。确认 4K 屏和 1080p 屏的实际刷新率后，再检查 [Neovide 和桌面](maintenance.md)。首次打开 Neovim 时需要联网安装插件和语法解析器。
