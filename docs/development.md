# 开发环境

[返回首页](../README.md) · [快捷键](shortcuts.md) · [维护指南](maintenance.md)

## 找到对应配置

Kitty 中的 Neovim 与 Neovide 读取同一份 [Lua 入口](../home/programs/neovim/config/init.lua)。[Neovide](../home/programs/neovide/default.nix) 直接调用 Home Manager 生成的 Neovim。编辑仓库后重建系统即可部署。

| 要调整的内容 | 文件 |
| --- | --- |
| 编译和调试工具、编辑器版本覆盖 | [系统开发软件包](../nixos/packages/development.nix) |
| Node.js、pnpm、Bun、Python 3.14、uv、Just | [用户软件包](../home/packages.nix) |
| 语言服务和格式化程序的可执行文件 | [Neovim 模块](../home/programs/neovim/default.nix) |
| 编辑区选项、快捷键和浮动终端 | [core/](../home/programs/neovim/config/lua/core/) |
| 插件入口、安装和按需加载 | [plugins/init.lua](../home/programs/neovim/config/lua/plugins/init.lua) |
| 补全、签名和命令行搜索 | [completion.lua](../home/programs/neovim/config/lua/plugins/completion.lua) |
| 语言服务注册与项目识别 | [lsp/init.lua](../home/programs/neovim/config/lua/lsp/init.lua)、[lsp/frontend.lua](../home/programs/neovim/config/lua/lsp/frontend.lua) |
| 搜索、文件浏览和项目导航 | [navigation.lua](../home/programs/neovim/config/lua/plugins/navigation.lua)、[Telescope](../home/programs/neovim/config/lua/plugins/navigation/telescope.lua) |
| 编辑、格式化与撤销 | [editor.lua](../home/programs/neovim/config/lua/plugins/editor.lua) |
| Darcula 调色板和高亮 | [theme/darcula.lua](../home/programs/neovim/config/lua/theme/darcula.lua)、[colors/darcula.lua](../home/programs/neovim/config/colors/darcula.lua) |

首次启动需要联网。lazy.nvim 读取[插件锁](../home/programs/neovim/config/lazy-lock.json)中的 50 项，语法高亮和解析器由 [Tree-sitter 配置](../home/programs/neovim/config/lua/plugins/syntax.lua)管理。撤销记录和插件锁的可写副本位于 `~/.local/state/nvim/`。语言服务优先使用 Nix 的工具，[Mason](../home/programs/neovim/config/lua/lsp/mason.lua) 补充缺少的服务。

## TypeScript 与 React

1. 安装项目依赖，确认项目具备相应版本的 React 类型声明。打开 `.ts`、`.tsx` 或 `.jsx` 文件，vtsls 会显示推断出的变量和函数返回类型。普通模式按 `K` 查看组件属性或 Hook 的类型。
2. 输入 `useState` 或组件名，从 Blink 菜单中选择带模块来源的候选项。用 `Ctrl + N` 选择、`Ctrl + Y` 确认、`Ctrl + E` 取消。确认候选项时可插入对应的 `import`，粘贴代码后可用 `Ctrl + Shift + P` 集中补齐导入。
3. 在 JSX 或 TSX 中输入 `<Panel>`，插件会补上 `</Panel>`，编辑名称后同步另一端。[标签配置](../home/programs/neovim/config/lua/plugins/frontend.lua)只在 JSX 和 TSX 开启配对。带项目标记的 JSX、TSX、HTML 和 CSS 等文件中可以使用 Emmet 缩写，例如 `div.card`。

语言服务按打开文件所属项目选择。从桌面启动编辑器时也适用。

- 默认只在 `~/workspace` 及其子目录启用项目 TypeScript SDK、ESLint 和 Tailwind。可通过 `NVIM_TRUSTED_ROOTS` 覆盖，多个目录用冒号分隔。该设置只控制这三项。
- 项目 SDK 需要依赖锁文件和项目目录内的 `node_modules/typescript/lib/tsserver.js`，条件不满足时使用 vtsls 自带版本。
- ESLint 检查配置文件或 `package.json` 中的 `eslintConfig`。Tailwind 检查配置文件或项目依赖。存在 Biome 配置时优先启用 Biome，避免重复启动 ESLint。
- 保存、`:Format` 和格式化按键统一走 Conform。带 Biome 配置的 JS、TS、JSX、TSX、CSS、JSON、JSONC 和 GraphQL 走 Biome，其他已配置的前端文件沿用 Prettier。ESLint 不承担保存格式化。

## Go、Python 与 Lua

[gopls 和 go.nvim](../home/programs/neovim/config/lua/lsp/go.lua) 提供 Go 语言服务、命令和测试。Go 使用 goimports，Python 通过 Ruff 修复和格式化，Lua 使用 StyLua。

[Go 调试配置](../home/programs/neovim/config/lua/plugins/debug.lua)提供 Delve 本机连接。在 Go 项目目录中启动调试服务。

```sh
dlv debug --headless --listen=127.0.0.1:38697 .
```

在 Neovim 中执行 `:DapToggleBreakpoint` 设置断点，执行 `:DapContinue` 并选择 `Attach remote` 连接调试器。

## 导航、冲突和预览

- **代码大纲**　在支持文档符号的文件中按 `F3`，用 `o` 展开或折叠节点，回车跳转，`q` 关闭。
- **项目搜索**　用 `:Telescope projects` 列出项目，`:Telescope oldfiles` 打开最近文件。需要专注编辑时用 `:TZAtaraxis`，或选中代码执行 `:TZNarrow`。
- **Git 冲突**　按 `F6` 打开 [Diffview](../home/programs/neovim/config/lua/plugins/git.lua)。普通差异为双栏，冲突为三栏。在合并结果窗格内按 `[x` 或 `]x` 定位冲突。`\co` 选择 ours，`\ct` 选择 theirs，`\ca` 保留双方。变基时请核对两个窗格的内容，检查结果后再保存和暂存。
- **Markdown**　在已保存的文件中按 `F5` 打开[浏览器预览](../home/programs/neovim/config/lua/plugins/markdown.lua)，再次按下或执行 `:LivePreview close` 停止服务。服务监听 `127.0.0.1:5500`，以文档目录为根目录。只预览可信文档。

## Git 工具

[Git 别名](../home/programs/git/default.nix)中，`git af` 用 fzf 多选文件并暂存，`git df` 选择提交并查看差异，`git edit-unmerged` 用 Neovim 打开尚未解决冲突的文件。

可选的 `aicommits-cn` 和 `aicommits-en` 使用 [aicommits](../home/scripts/aicommits.nix) 生成中文或英文提交信息。首次使用前运行 `aicommits setup` 配置服务。调用时会将暂存的变更交给所选模型，先用 `git diff --cached` 检查内容。仓库不提供密钥。
