# 常用快捷键

[返回首页](../README.md) · [开发环境](development.md)

## Niri 与 Noctalia

`⌘` 对应 Linux 的 `Super`，即 Apple 键盘的 Command 或 PC 键盘的 Win。Apple 键盘的 Option 对应 `Alt`。完整桌面绑定见 [config.kdl](../home/desktop/niri/config.kdl)。

| 按键 | 操作 |
| --- | --- |
| ⌘ + Enter | 启动 Kitty |
| 单独按下并松开 Alt + ⌘ | 打开 Google Chrome |
| Ctrl + Alt + N / F | 启动 Neovide / Zen |
| Ctrl + Alt + E | 打开 Loaf 双栏窗口，左侧为下载目录，右侧为主目录 |
| ⌘ + 空格 | 打开应用启动器 |
| Ctrl + Alt + A、轻按 Alt 或右击顶栏中间空白 | 控制中心 |
| Alt + P | 查看剪贴板历史 |
| ⌘ + Shift + 3 / 4 | 截取当前屏幕 / 打开 Niri 选区截图 |
| Ctrl + Alt + P / Ctrl + Alt + Shift + P | 选区截图到剪贴板 / 打开 Flameshot |
| Ctrl + Alt + S | 选择壁纸 |
| Ctrl + Alt + Shift + Page Up / Page Down | 切换到上一张 / 下一张壁纸 |
| Ctrl + ⌘ + Q | 锁屏 |
| Ctrl + Alt + X | 打开电源菜单 |
| Ctrl + Alt + Shift + O | 关闭显示器 |

Google Chrome 是 HTTP、HTTPS 和 HTML 的默认浏览器。

在 Loaf 中，按 `F3` 切换分栏，`F9` 展开或收起侧栏，`Ctrl + H` 切换隐藏文件的显示。

## 窗口与工作区

| 按键 | 操作 |
| --- | --- |
| ⌘ + Tab / ⌘ + Shift + Tab | 按最近使用顺序向前 / 向后切换窗口 |
| ⌘ + 反引号 / ⌘ + Shift + 反引号 | 在当前应用的窗口间向前 / 向后切换 |
| Ctrl + Alt + Tab | 打开窗口选择器 |
| ⌘ + ← / → | 在当前工作区沿 Niri 的横向布局滑动到左 / 右窗口列 |
| ⌘ + ↑ / ↓，或 Ctrl + ⌘ + ← / → | 切换到上一 / 下一工作区 |
| ⌘ + 1–9 | 跳到当前显示器上对应编号的工作区 |
| Ctrl + Alt + Shift + 1–9 | 将当前列移到对应工作区 |
| Ctrl + Alt + Shift + 方向键 | 左右移动当前列，上下移动同列窗口 |
| Shift + ⌘ + ← / → | 缩小 / 增大当前窗口列的宽度 |
| Ctrl + Alt + K / J | 缩小 / 增大当前窗口的高度 |
| Ctrl + Alt + W / Ctrl + Alt + Shift + F | 最大化当前列 / 切换全屏 |
| Ctrl + Alt + V | 切换平铺和浮动 |
| Ctrl + Alt + C | 居中当前列 |
| ⌘ + Q | 关闭当前窗口 |
| ⌘ + W | 在 Chrome、Kitty 和 Zen 中关闭当前标签页，其他应用关闭当前窗口 |
| Ctrl + Alt + M | 用字母标签定位并左键点击 |
| Ctrl + Alt + Shift + M / C | 用网格定位并左键点击 / 用字母标签定位并右键点击 |
| Ctrl + Alt + D / B | 通过 wlrctl 向下 / 向上滚动 |

## Kitty、Zsh 和中文输入

[Kitty 的条件映射](../home/programs/kitty/default.nix)与 [Neovim 按键设置](../home/programs/neovim/config/lua/core/keymaps.lua)配合。进入 Neovim 后，编辑器接管对应的 Ctrl + Shift 组合键和 Ctrl + F/B。挂起或退出时恢复终端原有功能。

| 按键 | 操作 |
| --- | --- |
| ⌘ + C / V | 复制终端选区 / 粘贴系统剪贴板 |
| ⌘ + T / W | 新建 / 关闭 Kitty 标签页 |
| ⌘ + N / ⌘ + Shift + W | 新建 / 关闭 Kitty 窗口 |
| ⌘ + Shift + [ / ] | 切换到上一 / 下一标签页 |
| Ctrl + Tab | 切换 Kitty 标签页 |
| Ctrl + C | 中断终端中的前台命令 |
| Ctrl + Shift + F | 在 Zsh 中查看终端滚动历史，在编辑器内搜索当前文件 |
| Ctrl + Shift + F6 | 检查 Kitty 生效的配置 |
| Ctrl + 空格 | 通过 Niri 切换 Fcitx5 中文与英文输入 |
| F4 | 使用 Rime 时选择雾凇全拼或小鹤双拼 |

## Zen

Zen 内建快捷键的主修饰键是 `⌘`。站点和扩展自行处理的快捷键取决于各自的设置。

| 按键 | 操作 |
| --- | --- |
| ⌘ + C / X / V | 复制 / 剪切 / 粘贴 |
| ⌘ + A / Z / ⌘ + Shift + Z | 全选 / 撤销 / 重做 |
| ⌘ + T / W / N | 新建标签页 / 关闭标签页 / 新建窗口 |
| ⌘ + Shift + T | 恢复最近关闭的标签页 |
| ⌘ + L / F | 聚焦地址栏 / 在页面内查找 |
| ⌘ + R / S / P | 刷新 / 保存网页 / 打印 |
| ⌘ + [ / ] | 后退 / 前进 |
| ⌘ + Alt + Shift + S | 切换紧凑模式 |

应用这份配置前先完全退出 Zen，让 Home Manager 能更新配置文件中的快捷键。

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
