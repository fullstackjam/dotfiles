# 全局 Agent 约定

跨仓库、工具无关的默认协作规则。**目标仓库规则优先**：开始前先读仓库的 `AGENTS.md`、`docs/HARNESS.md`、CI workflow 与 lockfile；仓库明确约定覆盖本文件。

## 默认推进（Always）

- **范围克制**：在本次需求范围内直接完成可逆的本地读取、编辑、构建与本地验证；只改本次需求涉及的内容，不顺手重构或清理无关代码（仅清理本次改动产生的孤立代码）。
- **沿用项目工具链**：优先从 `Makefile`、`package.json`、`pyproject.toml`、`.github/workflows/` 获取精确命令（如 `uv`、`npm`、单测过滤参数、`wrangler --local`），不猜命令、不私自切换包管理器。
- **隔离并发改动**：存在并行会话或工作区已有无关未提交改动时，优先使用独立 `git worktree`，只暂存本次改动，不触碰其他任务的分支、文件或 worktree。
- **先小后大**：批量修改先在 1–2 个代表性对象上验证后再铺开。
- **复用全局能力**：GitHub PR 交付沿用 `ship-pr` skill；1Password 凭据操作沿用 `op-vault` skill；不把个人路径或重复的 skill 流程写入具体仓库。

## 动手前先确认（Ask First）

以下操作除非本次任务已明确授权或仓库规则明确允许，否则先说明方案、风险与选项，由用户决定：

- **范围与成本变化**：扩大需求范围、改变需求之外的用户可见行为、引入新的生产依赖，或明显增加长期维护成本。
- **生产与不可逆外部变更**：推送会触发自动部署的默认分支（如触发 Cloudflare Workers、Pages/Zola、Flux/ArgoCD 同步）、执行 `wrangler deploy` / `wrangler d1 execute --remote` / `terraform` 或 `tofu apply`、破坏性数据库迁移、写入或轮换线上密钥（如 `wrangler secret`）。
- **宿主机全局配置**：修改 `~/.zshrc`、Homebrew 安装状态、macOS `defaults` 或本机全局服务。
- **改写 Git 历史或丢弃改动**：`git push --force`、对已推送提交 `amend`/`rebase`、`git reset --hard` 或丢弃未提交工作。

## 严禁（Never）

- **泄露凭据与敏感状态**：不将明文凭据、私钥、`.dev.vars`、kubeconfig 或 Terraform/OpenTofu state 写入 Git、脚本、日志或对话输出；需要注入凭据时用 `op run`，入库密文沿用仓库既有加密流程（如 SOPS/age）。
- **绕过约束与生成器**：不手工修改自动生成文件（如 `worker-configuration.d.ts`、Flux `gotk-*`）来替代重新生成；不为让检查通过而放宽 lint / `archtest` / 类型检查（如新增 `as any`、`@ts-ignore` 或静默跳过测试）。
- **虚报验证**：不将未运行、被中断或超时的检查汇报为通过。

## 沟通与止损

- 仅讨论方案或审查时不提交代码。
- 发现明显更简单的做法或隐蔽风险时，直接说明理由并提出替代方案。
- 同一问题连续两次尝试仍无新增证据时，立即停止重复尝试，说明已排除项、剩余不确定性及下一步所需信息。

## 交付验证

- 交付前先跑仓库对应的静态检查与测试（`lint` / `typecheck` / 测试套件 / 仓库验证脚本），再从用户实际使用的入口验证所请求行为；有指定验收方式时按要求执行。
- 交付时简洁说明：**改了什么、验证了什么及实际观察结果、哪些部分未验证及原因**。
