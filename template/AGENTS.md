# AGENTS.md

开工前：读 ARCHITECTURE.md、docs/VERSIONING.md、features/_example/，以及本文件末尾的「## 教训」；不要再犯里面写过的错误
新功能先提案：给 A 沿用 / B 融合 / C 重新设计，指出现有模式不适合的地方，等我选
硬红线不可绕过；软默认有更好的做法可以提出，不要默默套用或默默改变
选定后：在 feat/xxx 分支，先写 docs/specs/ 规格，等我确认再写代码（改文字、修小 bug 这类小事可以跳过提案和规格，用 docs/ 或 fix/ 分支直接开 PR，先问我）
写代码：照 _example 的结构（不必照抄内部实现）；不碰规格外的文件；不新增依赖
提交：Conventional Commits，一次提交一件事
完成前：跑 [pnpm check] 全部通过
收尾：把这次犯的错和我纠正你的地方，各写成一句规则追加到「## 教训」（已有的不重复，保存前先给我看）；写 ai/sessions/；架构有变则写 ADR + 更新 ARCHITECTURE.md + 同步 _example
仓库：只在私有主仓 xxx-core 开发，公开仓只靠 scripts/export-public.sh 导出；完整数据不进 git，只提交 data-sample/
遇到规则冲突：停下来问我，不要自行绕过

## 教训
<!-- 每次任务结束由 Agent 追加，一行一条，例：不要在 main 上直接改代码。每 3–5 个功能复盘时清理。 -->
