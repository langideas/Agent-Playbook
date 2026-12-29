# Agent Playbook · Agent 操作指南

[![License: MIT](https://img.shields.io/badge/license-MIT-yellow)](LICENSE) [![Companion: OrdCat](https://img.shields.io/badge/companion-OrdCat-blue)](https://github.com/langideas/OrdCat) [![X: @LangIdeas](https://img.shields.io/badge/X-%40LangIdeas-black?logo=x)](https://x.com/LangIdeas)

> 让 AI 守住架构，又不扼杀好点子。

[English](README.md) · 中文

> AI 会忘，仓库不会。
> 一套给“零代码背景、靠 AI Agent 做产品”的人用的项目骨架：架构文档 + AI 工作流 + 仓库矩阵 + 版本规则，复制即用。

我是 [@LangIdeas](https://x.com/LangIdeas)，没有编程背景，全程用 AI Agent 做出了 OrdCat。这套东西是我踩坑后整理出来的，解决三个问题：

| 问题 | 这套指南的解法 | 详细说明 |
|---|---|---|
| **架构漂移**：AI 上下文有限，加功能时换库、换写法，项目越改越乱，最后烂尾 | 开工前定好架构，写进 `ARCHITECTURE.md`；每次任务先读再动手 | [01 为什么](docs/guide/01-why.md) |
| **约束太死**：规则写死了，AI 只会复制旧模式，错过更好的方案 | 规则分两级（硬红线 / 软默认）+ 先提案 A/B/C 再开工 + spike 实验分支 + 文档随项目升级 | [03 日常工作流](docs/guide/03-daily-workflow.md) |
| **仓库怎么分**：代码、数据、开源部分、AI 记录混在一起 | 私有主仓是唯一真源，按白名单单向导出到公开仓；数据走 LFS / 对象存储 | [04 仓库矩阵](docs/guide/04-repo-matrix.md) |

![架构漂移](docs/images/01-architecture-drift.png)

---

## 30 秒看懂

```
开工前   和 AI 讨论架构 → 写成 ARCHITECTURE.md → 锁进仓库
每个功能 提案模式（A 沿用 / B 融合 / C 重设计，你来选）
        → 开工模式（新会话：规格 → feat 分支 → 检查全绿 → 会话记录 → Squash PR）
架构要变 写 ADR → 更新 ARCHITECTURE.md（架构版本 +1）→ 同步样板和 CI
每次任务 开工先读 AGENTS.md 的「## 教训」→ 结束把犯的错和纠正追加进去
每 3–5 个功能 大扫除：查代码偏离，也查规则本身是否过时
```

![先提案再开工](docs/images/03-propose-then-build.png)

---

## 最快开局：把这段发给你的 AI Agent

在新项目里，第一句话发下面这段（把最后一行换成你的想法）。Agent 会自己把模板复制进项目，规则变成项目里的文件，以后每次开工都会自动读取。

> 只把图或链接发给 AI 是不够的：图是给人看的，链接它读完，下一个会话就忘了。

```
请先不要写任何业务代码。

1. 克隆 https://github.com/langideas/Agent-Playbook，把里面 template/ 文件夹的全部内容（包括 . 开头的隐藏文件）复制到当前项目根目录，然后删掉克隆下来的临时文件夹。
2. 读一遍该仓库的 docs/guide/02-quickstart.md 和 docs/guide/04-repo-matrix.md，了解整套工作流程和仓库矩阵（当前项目就是私有主仓 xxx-core）。
3. 按 ai/prompts/00-init-architecture.md 的步骤，先在当前文件夹和我一起定架构、填写 ARCHITECTURE.md 和 AGENTS.md，再规划仓库矩阵；建 Org 和仓库要等我确认名字。
4. 以后这个项目的所有开发都按 AGENTS.md 和 ARCHITECTURE.md 来。

我的项目想法：<在这里写你的想法>
```

适用于能用终端的 Agent（Claude Code、Codex、Cursor 等）。网页版 AI 不能克隆仓库，就按下面的手动步骤来。

---

## 快速开始（个人项目做完前 4 步就能开工）

![七步起步](docs/images/06-quick-start.png)

1. **复制模板**：把 [`template/`](template/) 里的文件复制到你的新项目根目录
2. **和 AI 定架构**：把 [`template/ai/prompts/00-init-architecture.md`](template/ai/prompts/00-init-architecture.md) 发给 AI，讨论后让它填好 `ARCHITECTURE.md`
3. **让 AI 先做样板**：用 `features/_example/` 做一个最小功能，配好 CI 检查
4. **每个新功能**：先发 [提案提示词](template/ai/prompts/01-propose.md)，选定后开新会话发 [开工提示词](template/ai/prompts/02-build.md)

完整的手把手步骤（含命令和提示词）见 👉 **[02 详细操作步骤](docs/guide/02-quickstart.md)**

---

## 目录

```
Agent-Playbook/
├── README.md（英文）/ README.zh.md（中文）
├── docs/
│   ├── guide/
│   │   ├── 01-why.md               问题：架构漂移 & 约束太死
│   │   ├── 02-quickstart.md        从零到第一个功能的详细步骤
│   │   ├── 03-daily-workflow.md    日常使用：提案 → 开工 → 升级架构
│   │   ├── 04-repo-matrix.md       仓库矩阵、开源导出、数据存放
│   │   ├── 05-tools.md             Claude Code / Cursor / Codex / Copilot 接入
│   │   ├── 06-faq.md               常见问题
│   │   ├── 07-team.md              团队协作：拉成员一起开发
│   │   └── en/                     英文版教程
│   ├── ai-journey/                 实战记录：按教程真正跑一遍遇到的问题
│   └── images/                     说明图
├── template-en/                    英文版模板
└── template/                       ← 复制到你的项目里（中文版）
    ├── ARCHITECTURE.md             技术蓝图 + 硬红线 + AI 工作流（≤200 行）
    ├── AGENTS.md                   AI 每次开工的短指令
    ├── CLAUDE.md                   Claude Code 入口（指向 AGENTS.md）
    ├── CHANGELOG.md
    ├── docs/VERSIONING.md          分支、提交、发版、回滚
    ├── docs/specs/_TEMPLATE.md     功能规格（含 A/B/C 方案）
    ├── ai/decisions/_TEMPLATE.md   ADR：架构为什么变
    ├── ai/sessions/_TEMPLATE.md    AI 会话记录
    ├── ai/prompts/                 复制即用的提示词
    ├── features/_example/          Golden Path 样板说明
    ├── scripts/export-public.sh    按白名单导出公开仓
    ├── public-manifest.txt         开源白名单
    ├── .github/                    PR 模板、CI、release-please
    ├── .gitignore  .env.example  commitlint.config.js
```

## 文档分工

| 文档 | 给谁看 | 管什么 |
|---|---|---|
| `ARCHITECTURE.md` | AI + 你 | 系统是什么、红线、AI 工作流 |
| `AGENTS.md` | AI | 每次开工的简短指令 |
| `docs/VERSIONING.md` | AI + 你 | 分支、提交、发版、回滚 |
| `docs/specs/` | AI + 你 | 每个功能的规格和方案选择 |
| `ai/decisions/` | AI + 你 | 架构为什么这样变（ADR） |
| `ai/sessions/` | 你 | AI 会话记录（脱敏精选后可公开） |

## 核心理念

- **AI 需要的是一张项目地图，而不只是指令。**
- **严在该严的地方，松在能松的地方。** 硬红线锁地基，软默认留给更好的想法。
- **先提案，再开工。** AI 每次先拿出新想法，你来选，确认符合规则再写代码。
- **文档随项目成长，而不是把项目冻住。**

## 许可

[MIT](LICENSE) —— 随便用、改、分发，保留版权声明即可。欢迎提 Issue 和 PR，也欢迎在 X 上 [@LangIdeas](https://x.com/LangIdeas) 分享你的用法。
