# VERSIONING.md：Git 版本管理规则

## 1. 版本号（SemVer）
`主版本.次版本.修订号`，如 `v1.4.2`
- 主版本：不兼容改动（接口、数据结构大改）
- 次版本：新增功能，向下兼容
- 修订号：修 bug
- 1.0 前用 `v0.x.y`；测试版 `v1.2.0-beta.1`

## 2. 分支
```
main        永远可运行，受保护：CI 不过不能合并，禁止 force push
feat/xxx    新功能（一个功能 = 一个分支 = 一个 AI 会话）
fix/xxx     修 bug
spike/xxx   实验原型，永不合并
hotfix/xxx  线上紧急修复，从最新 tag 拉出
release/x.y 可选：大版本前的稳定分支
```
- 一人开发也走 PR；合并用 Squash merge，一个功能 = main 上一条提交。

## 3. 提交信息（Conventional Commits，commitlint 强制）
```
feat: 新增登录功能            → 次版本 +1
fix: 修复超时不释放连接        → 修订号 +1
feat!: 重构用户数据结构        → 主版本 +1（或正文写 BREAKING CHANGE）
docs: / refactor: / test: / chore: / perf:  → 不升版本
```
一次提交只做一件事。

## 4. 发版
- 工具：release-please（GitHub Action）或 git-cliff（本地）
- 流程：
  1. feat 分支 → PR → CI 全绿 → Squash 合入 main
  2. release-please 自动更新“发版 PR”（版本号 + CHANGELOG.md）
  3. 大版本前跑浸泡测试
  4. 合并发版 PR → 自动打 tag `vX.Y.Z` + GitHub Release
  5. tag 触发：部署 + 按 public-manifest.txt 导出公开仓
- 编译产物挂 GitHub Release，不进仓库。

## 5. 公开仓版本同步
- 版本号以私有主仓为准，公开仓用同一 tag。
- 公开仓 CHANGELOG 只保留开源部分条目（导出脚本过滤）。
- Open Core 模式下，公开模块独立版本号，私有仓在依赖中锁定。

## 6. 文档与数据的版本
- ARCHITECTURE.md 头部记录“架构版本 vN（对应代码 vX.Y.Z）”，每次变化对应一条 ADR。
- 数据库迁移只增不改；数据集按 `data-vN/` 分版本。
- lockfile（`pnpm-lock.yaml` / `Cargo.lock`）必须提交。

## 7. 回滚
- 某功能出问题：`git revert <squash 提交>`，发修订版
- 线上崩溃：重新部署上一个稳定 tag
- AI 把本地改乱：`git switch main` 回到干净状态，删掉 feat 分支重来
