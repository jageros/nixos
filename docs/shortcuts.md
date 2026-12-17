# 常用快捷键

[返回首页](../README.md) · [开发环境](development.md)

## Niri 与 Noctalia

`Super` 对应键盘上的 Windows 键。完整桌面绑定见 [config.kdl](../home/desktop/niri/config.kdl)。

| 按键 | 操作 |
| --- | --- |
| Super + Enter / N | 启动 Kitty / Neovide |
| Super + E | 打开 Loaf 双栏窗口，左侧为下载目录，右侧为主目录 |
| Super + F | 打开 Zen |
| Super + 空格 | 打开应用启动器 |
| Super + A、轻按 Alt 或右击顶栏中间空白 | 控制中心 |
| Alt + P | 查看剪贴板历史 |
| Super + P / Super + Ctrl + P | 截图到剪贴板 / 打开 Flameshot |
| Super + S | 选择壁纸 |
| Super + Alt + ← / → | 切换到上一张或下一张壁纸 |
| Super + L / X | 锁屏 / 电源菜单 |
| Super + Shift + P | 关闭显示器 |

在 Loaf 中，按 `F3` 切换分栏，`F9` 展开或收起侧栏，`Ctrl + H` 切换隐藏文件的显示。

## 窗口与工作区

| 按键 | 操作 |
| --- | --- |
| Super + Tab | 打开窗口选择器 |
| Super + 方向键 | 左右切换列，上下切换同列窗口 |
| Super + 1–9 | 切换工作区 |
| Super + Shift + 1–9 | 将当前列移到对应工作区 |
| Super + Ctrl + H / L | 将当前列左移或右移 |
| Super + Ctrl + ↑ / ↓ | 在当前列移动窗口 |
| Super + Shift + 方向键 | 左右调整列宽，上下调整窗口高度 |
| Super + W / Super + Shift + F | 最大化当前列 / 切换全屏 |
| Super + V | 切换平铺和浮动 |
| Super + C / Q | 居中当前列 / 关闭窗口 |
| Super + K | 用字母标签定位并左键点击 |
| Super + Alt + K / C | 用网格定位并左键点击 / 用字母标签定位并右键点击 |
| Super + J / U | 通过 wlrctl 滚动 |

## Kitty、Zsh 和中文输入

[Kitty 的条件映射](../home/programs/kitty/default.nix)与 [Neovim 按键设置](../home/programs/neovim/config/lua/core/keymaps.lua)配合。进入 Neovim 后，编辑器接管对应的 Ctrl + Shift 组合键和 Ctrl + F/B。挂起或退出时恢复终端原有功能。

| 按键 | 操作 |
| --- | --- |
| Ctrl + Tab | 切换 Kitty 标签页 |
| Ctrl + Shift + F | 在 Zsh 中查看终端滚动历史，在编辑器内搜索当前文件 |
| Ctrl + Shift + F6 | 检查 Kitty 生效的配置 |
| Ctrl + 空格 | 切换输入法 |
| F4 | 使用 Rime 时选择雾凇全拼或小鹤双拼 |

## Neovim 与 Neovide

| Linux 按键 | 操作 |
| --- | --- |
| Ctrl + Shift + S / W | 保存 / 关闭当前文件 |
| Ctrl + Shift + C / X / V | 复制 / 剪切 / 粘贴 |
| Ctrl + Shift + A / D | 全选 / 向下复制当前行或选区 |
| Ctrl + Shift + Z / R | 撤销 / 重做 |
| Ctrl + Shift + / | 切换注释 |
| Ctrl + Shift + T / E | 文件树 / 浮窗文件浏览器 |
| Ctrl + Shift + O | 查找项目文件 |
| Ctrl + Shift + F / G | 搜索当前文件 / 搜索整个项目 |
| Ctrl + Shift + B / K | 跳转到定义 / 实现 |
| Ctrl + Shift + P | 补齐缺少的导入，Go 整理导入 |
| Ctrl + Shift + L | 格式化 |
| Shift + 方向键 | 在编辑器分窗之间切换焦点 |
| F3 | 普通模式切换代码结构大纲 |
| F5 | 普通模式切换 Markdown 浏览器预览 |
| F6 | 普通模式切换 Git 差异和冲突视图 |
| F7 | 插入模式手动补全、查看或隐藏说明 |
| F8 | 在 Telescope 实时搜索或动态工作区符号搜索中继续模糊筛选 |
| F12 | 打开或隐藏浮动终端 |

终端无法区分修饰键时，先按 F2，再按对应小写字母。例如 `F2` 后按 `s` 保存，按 `p` 补齐导入。
