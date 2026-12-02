# Dotfiles 仓库约定

- 本仓库维护个人配置源码、全局 agent 规则（`agents/AGENTS.md`）及个人 skills（`agents/skills/`）。
- 改动已链接文件直接生效；新增、移动或删除受管文件与 skills 后，运行 `make install` 更新链接。不要单独 `stow` `agents/` 目录。
- 提交前运行 `make check`；修改部署脚本、链接规则或 `Makefile` 时，额外运行 `make test`。
- 明确修改本仓库时，直接在 `master` 上修改、提交并推送，只提交本次改动；仅讨论方案时不提交。
- 不将运行状态（`~/.agents/state/`）、链接记录（`~/.local/share/dotfiles/`）及本机覆盖文件纳入仓库。
