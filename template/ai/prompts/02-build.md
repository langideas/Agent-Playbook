# 02 开工模式（选定方案后，开一个新会话用）

> 用法：新会话。把 <功能名>、<选定方案> 换掉，并把上一轮提案里选中的方案内容粘贴进来。

---

【开工模式】

先读 ARCHITECTURE.md、AGENTS.md、docs/VERSIONING.md、features/_example/。

功能：<功能名>
我选定的方案：<A / B / C，以及要点>

请按顺序：
1. 按 docs/specs/_TEMPLATE.md 写 docs/specs/YYYY-MM-DD-<功能名>.md，写完停下等我确认
2. 我确认后，新建分支 feat/<功能名>
3. 小步实现，每一步都能运行；照 features/_example/ 的结构，不必照抄内部实现
4. 只改规格里列出的文件；不新增规格外的依赖
5. 提交用 Conventional Commits，一次提交一件事
6. 跑全部检查，必须全部通过；不允许为了通过而修改或删除测试
7. 写 ai/sessions/YYYY-MM-DD-<主题>.md
8. 如果过程中发现必须改架构：停下来告诉我，写 ADR 草稿，不要自行绕过红线

完成后告诉我：改了什么、怎么验证、还有什么风险。
