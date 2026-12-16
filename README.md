# Dotfiles

我的 macOS 开发环境配置：Ghostty、Zsh、Git、SSH、Zed，以及日常使用的 agent 规则和个人 skills。

## 安装

先准备 Python 3 和 Oh My Zsh，再用 `brew bundle` 安装 `Brewfile` 中的命令行工具。
本仓库只管理配置，不代替软件安装、账号登录或凭据管理。

```bash
make check       # 检查语法、链接冲突和 diff，不写入文件
make install     # 更新受管链接
make test        # 临时 HOME 中验证安装、迁移、重复执行和卸载
make uninstall   # 移除受管链接，保留源码和用户数据
```

`Brewfile` 列出安装器和 Shell 配置用到的工具（Stow、fzf、zoxide、pyenv、uv、Bun）；Oh My Zsh 插件和其他软件由机器初始化流程准备。

## 配置来源

| 内容 | 源码 | 安装入口 |
| --- | --- | --- |
| 终端、Shell、Git、SSH、编辑器 | `ghostty/`、`zsh/`、`git/`、`ssh/`、`zed/` | 用户目录中的配置链接 |
| 通用 agent 规则 | `agents/AGENTS.md` | `~/.codex/AGENTS.md`、`~/.gemini/config/AGENTS.md`、`~/.claude/CLAUDE.md` |
| 通用 skills | `agents/skills/` | `~/.agents/skills/<name>`、`~/.gemini/config/skills/<name>`、`~/.claude/skills/<name>` |
| 链接归属记录 | 不入仓库 | `~/.local/share/dotfiles/` |
| agent 运行状态 | 不入仓库 | `~/.agents/state/` |

配置和 skills 链接源码；改动直接生效。新增或迁移文件后运行 `make install`。
`~/.agents` 保持真实目录，安装器保留用户自行添加的 skills 和运行状态。
不要单独 Stow 已由安装器管理的 agent 目录。

## 个人 skills

| 类别 | Skill | 何时使用 |
| --- | --- | --- |
| 凭据操作 | [op-vault](agents/skills/op-vault/SKILL.md) | 定位 1Password 条目、注入凭据并验证条目修改 |
| 代码交付 | [ship-pr](agents/skills/ship-pr/SKILL.md) | 提交 GitHub PR 并推进 CI、审查、修复与合并 |

分类只用于查找，安装目录保持扁平。通用协作偏好维护在 `agents/AGENTS.md`，
项目专属的启动、复现和验收流程放在对应项目；插件提供的 skills 由插件维护。

## 本机覆盖

SSH 和 Zsh 支持以下不入仓库的可选本地配置文件：

```text
~/.ssh/config.local
~/.config/zsh/local.zsh
~/.config/zsh/local.zshenv
```

<!-- claude code review probe, will be closed -->
