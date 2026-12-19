# 02 详细操作步骤：从零到第一个功能

![七步起步](../images/06-quick-start.png)

> 适合：零代码背景、用 Claude Code / Cursor / Codex 等 AI Agent 写项目的人。
> 个人项目做完第 1–4 步就可以正常开发；第 5–7 步等你要开源、数据变大时再做。
> 下面的命令都可以直接让 AI 帮你执行，你只要看懂每一步在干什么。

---

## 第 0 步：准备

- 一个 GitHub 账号
- 本机装好 `git`（终端输入 `git --version` 能看到版本号即可）
- 一个 AI 编程工具（接入方式见 [05 工具接入](05-tools.md)）

---

## 第 1 步：建 Organization 和私有主仓

> 用 README 里“发给 AI Agent 的一段话”开工时，Agent 会先在本地文件夹定架构（第 2 步），定完再做这一步，然后把文件推上去。两种顺序都可以。

**为什么**：Organization 免费版可以建无限个私有仓库，以后公开仓、数据仓、官网都放在同一个 Org 下，矩阵一目了然。

1. GitHub 右上角头像 → **Your organizations** → **New organization** → 选 **Free**
   - 起名：一个产品一个 Org，用品牌名；仓库统一用产品名做前缀（`xxx-core`、`xxx`、`xxx-data`……）。名字先在 GitHub 上确认没被占用
   - 如果让 AI Agent 帮你操作 GitHub，建好 Org 后记得给它的 GitHub 工具加上这个 Org 的权限，否则它推不上去
2. 在 Org 里新建仓库 `xxx-core`，可见性选 **Private**（`xxx` 换成你的项目名）
3. 克隆到本地，把本指南的 `template/` 里**所有文件（包括 `.` 开头的隐藏文件）**复制进去：

```bash
git clone https://github.com/<你的Org>/xxx-core.git
cd xxx-core
cp -r /path/to/Agent-Playbook/template/. .
git add . && git commit -m "chore: init from Agent-Playbook" && git push
```

4. **打开安全开关**：仓库 → Settings → 安全设置（页面上叫 Advanced Security 或 Code security）→ 开启 **Secret scanning** 和 **Push protection**（AI 不小心把密钥写进代码时，GitHub 会拦住推送）。⚠️ 私有仓库的密钥扫描属于付费功能（GitHub Secret Protection）；免费版先确保 `.gitignore` 包含 `.env`，公开仓则免费可用
5. **保护 main 分支**：Settings → Branches（或 Rules → Rulesets）→ 给 `main` 加规则：
   - Require a pull request before merging（必须走 PR）
   - Require status checks to pass（CI 不过不能合并，第 3 步配好 CI 后再勾选具体检查）
   - Block force pushes（禁止 force push）
   - ⚠️ **注意**：私有仓库的分支保护是 GitHub 付费功能（Pro / Team 及以上）。免费 Org 的私有仓里这些规则不会生效（公开仓免费可用）。两个选择：
     - 升级 Org 到 **GitHub Team**，规则才能强制执行（团队协作时推荐）
     - 继续用免费版：靠约定执行——永远走 PR、不直推 main，`AGENTS.md` 和硬红线第 8 条已经写明“不直推 main”。CI 依然会在每个 PR 上运行，只是不能“拦住”合并，合并前自己确认 CI 全绿
6. 检查 `.gitignore` 已包含：`.env`、`data/`、`*.db`、`node_modules/`、`target/`

> 💡 一个人做：先只建 `xxx-core`，其他仓到第 5–7 步需要时再建。有团队：现在就把矩阵一次建齐，每个仓放一份 README 写清“这里放什么、谁能推”，成员一看就知道往哪推。

✅ 完成标志：私有仓里能看到 `ARCHITECTURE.md`、`AGENTS.md`、`docs/`、`ai/` 等文件。

---

## 第 2 步：和 AI 一起定架构，填三份核心文档

这是整个方法最关键的一步。**先讨论，不写代码。**

1. 打开 AI 工具，新开一个会话
2. 把 [`ai/prompts/00-init-architecture.md`](../../template/ai/prompts/00-init-architecture.md) 的内容发给它，并把你的项目想法用大白话写在后面（中文就行）
3. AI 会先问你问题、再给 2–3 套技术方案。挑一套，不懂的地方让它用大白话解释
4. 定下来后，让它填写 `ARCHITECTURE.md`，**至少填完这四块**：
   - 第 0 节 硬红线（模板里的 8 条可以直接保留，`[N]` 改成具体数字，比如 10）
   - 第 1 节 项目概述（一句话定位、目标用户、MVP 功能、明确不做什么）
   - 第 2 节 技术栈（每一层选什么、版本号）
   - 第 3 节 模块注册表（每个模块负责什么、能依赖谁）
5. 让它把 `AGENTS.md` 里的 `[pnpm check]` 换成你项目真实的检查命令
6. `docs/VERSIONING.md` 一般不用改，通读一遍即可
7. 提交：

```bash
git add . && git commit -m "docs: define architecture v1" && git push
```

> 💡 文件里所有 `[方括号]` 都是要填的占位符。填完后让 AI 搜一遍：“列出所有还没填的 [ ] 占位符”。
> 💡 `ARCHITECTURE.md` 控制在 200 行内，太长 AI 反而读不进去。细节放 `docs/arch/`。

✅ 完成标志：`ARCHITECTURE.md` 里没有残留的 `[ ]` 占位符（路线图的复选框除外）。

---

## 第 3 步：让 AI 先做样板（Golden Path）和 CI

**为什么**：AI 最擅长“照着样子做”。先给它一个标准样板，以后每个功能都照这个结构来，就不会各写各的。

1. 新开会话，发：

```
先读 ARCHITECTURE.md 和 AGENTS.md。
在 features/_example/ 做一个最小的示例功能（比如“打招呼”接口 + 一个页面），
要求覆盖：目录结构、对外接口形状、错误处理、日志、单元测试。
不要做任何真实业务功能。完成后更新 features/_example/README.md 说明各文件的作用。
```

2. 再让它配好 CI（`.github/workflows/ci.yml` 已有骨架）：

```
按 ARCHITECTURE.md 第 8 节“机器强制清单”，把 .github/workflows/ci.yml 里的 TODO 换成本项目真实的检查命令，
至少包含：类型检查、lint、模块边界检查、单元测试、commitlint。
本地也要能用一条命令跑全部检查，并把这条命令写进 AGENTS.md。
```

3. 推送后去仓库 **Actions** 页面看 CI 是否全绿；全绿后回到第 1 步第 5 点，把这些检查设为必需（Required）

✅ 完成标志：`features/_example/` 能运行，CI 全绿。

---

## 第 4 步：每个功能走完整流程

![先提案再开工](../images/03-propose-then-build.png)

### 4.1 提案模式（只想不写代码）

新会话，发 [`ai/prompts/01-propose.md`](../../template/ai/prompts/01-propose.md)，把 `<功能描述>` 换成你想要的功能。

AI 会给出三个方案：

| 方案 | 含义 | 什么时候选 |
|---|---|---|
| A 沿用 | 完全按现有架构做 | 普通功能，现有结构够用 |
| B 融合 | 现有架构 + 新思路 | 最常用：保住地基，吸收好点子 |
| C 重新设计 | 如果从零开始会怎么做 | 用来发现现有架构的问题；真要采用需要写 ADR |

每个方案都要写：优势、代价、是否触碰红线、对现有代码的影响。**你来选**，并确认它没碰红线。

### 4.2 开工模式（开新会话）

> 一个功能 = 一个新会话 = 一个分支。长会话会“忘规则”。

1. 新会话，发 [`ai/prompts/02-build.md`](../../template/ai/prompts/02-build.md)，告诉它你选了哪个方案
2. AI 先写 `docs/specs/YYYY-MM-DD-功能名.md`，**你确认后它才写代码**
3. AI 新建分支 `feat/功能名`，小步实现，每步都能跑
4. 跑全部检查，必须全绿
5. AI 写会话记录 `ai/sessions/YYYY-MM-DD-主题.md`（目标、改动、踩的坑）
6. 开 PR → CI 全绿 → **Squash merge** 合进 main（一个功能 = main 上一条提交）

```bash
# AI 一般会自己执行，你看懂即可
git switch -c feat/login
# ……开发……
git push -u origin feat/login
# 然后在 GitHub 页面点 “Compare & pull request”，合并时选 “Squash and merge”
```

### 4.3 如果架构需要变

只在方案 C 被采用、或方案 B 改动了红线/模块结构时才需要：

1. 复制 `ai/decisions/_TEMPLATE.md` 写一条 ADR（为什么变、变成什么、放弃了哪些方案）
2. 更新 `ARCHITECTURE.md`，头部“架构版本”+1
3. 同步 `features/_example/`、脚手架、CI 规则，让新模式成为新的样板
4. 旧代码不用马上全改，记到 `ARCHITECTURE.md` 第 11 节“技术债与待迁移”

✅ 完成标志：功能合进 main，`docs/specs/` 和 `ai/sessions/` 各多一个文件。

---

## 第 5 步：确定开源模块，配置单向导出（要开源时再做）

![仓库矩阵](../images/04-repo-matrix.png)

1. 在 Org 里新建**公开**仓库 `xxx`
2. 编辑 `public-manifest.txt`，一行一个可以公开的路径（白名单，没写的都不会导出）
3. 本地试跑导出脚本，检查输出目录里没有私密内容：

```bash
bash scripts/export-public.sh ../xxx-public-preview
```

4. 没问题后推到公开仓，并打上和私有仓相同的 tag：

```bash
cd ../xxx-public-preview
git init && git add . && git commit -m "release: v0.1.0"
git remote add origin https://github.com/<你的Org>/xxx.git
git push -u origin main && git tag v0.1.0 && git push --tags
```

5. 公开仓选好 License：MIT（宽松，谁都能用）或 AGPL（允许商用，但别人改了再分发或做成网络服务，必须公开修改后的源码）。如果你只想让人看代码、不允许复制，那叫 source-available，不要写 open source
6. 外部 PR 在公开仓审核后，**手动合回私有主仓**，再导出，不要在公开仓直接开发

> ⚠️ 永远不要把私有仓直接改成公开：历史提交里可能有密钥和私有代码。要公开就新建仓导出，或用 `git filter-repo` 清洗历史后再公开。

---

## 第 6 步：数据上 LFS 或对象存储（数据变大时再做）

GitHub 建议仓库保持在 1 GB 内，单个文件超过 100 MB 会被拒绝推送。

| 数据量 | 放哪里 | 做法 |
|---|---|---|
| 几十 MB 的样例 | 仓库 `data-sample/` | 直接提交，公开仓也带上 |
| 几 GB 以内 | 私有仓 + Git LFS | 免费额度 10 GiB 存储 + 每月 10 GiB 下载流量（按账号/Org 计算） |
| 更大 | Cloudflare R2 / S3 | 仓库只存下载脚本和数据版本号 |

```bash
# Git LFS 示例
git lfs install
git lfs track "data/**"
git add .gitattributes && git commit -m "chore: track data with lfs"
```

数据集按 `data-v1/`、`data-v2/` 分版本，在 `ARCHITECTURE.md` 第 5 节写明当前用哪个版本。

---

## 第 7 步（可选）：官网和经验分享仓

- `<Org名>.github.io`：用 GitHub Pages 做官网或文档站（仓库名必须是这个格式；也可以在任意仓库开启 Pages）
- `xxx-ai-notes`：把 `ai/sessions/` 里的精华**脱敏**（删掉密钥、私人信息、商业细节）后公开，分享你和 AI 协作的经验

---

## 定期复盘：每 3–5 个功能做一次大扫除

新会话，发 [`ai/prompts/03-review.md`](../../template/ai/prompts/03-review.md)。这一轮**只整理、不加功能**：

- 对照 `ARCHITECTURE.md` 查代码偏离、重复代码、死代码
- 审查规则本身：哪些约束已经过时、在阻碍开发 → 该松的松，该升级的写 ADR

---

下一步 👉 [03 日常工作流](03-daily-workflow.md)
