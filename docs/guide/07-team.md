# 07 团队协作：拉成员一起在这套框架里开发

> 这一篇来自真实项目 OrdBox：一个人先搭好地基，再拉第一个成员进来，从入门到第一个 PR 全部跑通。

## 1. 先搭好地基，再拉人

按 [02 详细操作步骤](02-quickstart.md) 做完第 1–3 步：Org 和私有主仓、填好 `ARCHITECTURE.md` / `AGENTS.md`、`_example` 样板和 CI。**地基没打好前不要拉人进来**，否则每个人的 Agent 各写各的，架构很快就漂了。

有团队时，仓库矩阵（见 [04](04-repo-matrix.md)）建议**一次建齐**，每个仓放一份 README 写清“这里放什么、谁能推”，成员一看就知道往哪推。

## 2. 三份给成员的文件

| 文件 | 作用 |
|---|---|
| `CONTRIBUTING.md` | 成员怎么开始、一个功能怎么走、会话记录怎么命名 |
| `.github/CODEOWNERS` | 规则文件只有你能批 |
| Issue 模板 + 拆好的 Issue | 把当前版本拆成可以分给不同人的小任务，标出适合新人的那个 |

CODEOWNERS 示例：

```
/ARCHITECTURE.md   @你的用户名
/AGENTS.md         @你的用户名
/ai/decisions/     @你的用户名
/.github/          @你的用户名
```

这些都可以让你的 Agent 帮你写，每一步走 feat 分支 + PR。

## 3. 成员权限（免费版就够）

Org → **Settings → Member privileges**：

- **Base permissions** 设为 **Read**
- 关掉成员建仓库、fork 私有仓、删除或改可见性的权限

Org → **Teams** → 新建一个成员 Team，给仓库分配角色：

| 仓库 | 角色 |
|---|---|
| `xxx-core` | Write |
| `xxx-data`、`xxx-ai-notes` | 需要的人给 Write |
| `xxx`（公开仓）、官网 | Read，只由你导出或维护 |

**不要给任何人 Admin 或 Owner**：Admin 能关掉保护、删仓库、把私有仓改成公开。

⚠️ 免费 Org 的私有仓里，分支保护和“必须 CODEOWNERS 审批”不会强制生效，有 Write 的人技术上能直推 main。人少时靠约定 + 你亲自合并；人多了升级 GitHub Team。

邀请：Org → **People → Invite member** → 角色选 **Member** → 加进成员 Team。

## 4. 成员给自己 Agent 的指令：越短越好

规则已经写在仓库里，指令只要把 Agent 带到规则面前。**不要在指令里再写一遍流程**：重复写一遍会和仓库里的版本对不上，也会把成员和他的 Agent 定死。

成员每次开新会话都用这一段：

```
我是 <GitHub用户名>，在 <Org>/xxx-core 参与开发。

先同步最新的 main，读 CONTRIBUTING.md、ARCHITECTURE.md、AGENTS.md，再看 Issues 和 PR，告诉我项目做到哪了、我接下来适合做什么。

之后按仓库里的规则来；遇到规则冲突或需要改架构，停下来问我。
```

前提：成员已经接受 Org 邀请，他的 Agent 连上了他自己的 GitHub 账号。

## 5. 先跑一个测试 PR

正式开工前，让新成员先跑一次不改代码的测试 PR，确认分支、提交、CI、审批、合并整条路是通的：

```
我是 <GitHub用户名>，这次只是测试一下 <Org>/xxx-core 的 PR 流程，不写业务代码。

加一份很短的会话记录说明这是流程测试，按仓库里的规则开一个 PR，告诉我 PR 链接和 CI 结果。不要自己合并，等 @<你的用户名> 来合。
```

有些 Agent 会把 PR 开成草稿（Draft），意思是“还没准备好让人审”，让它标为 **Ready for review** 即可。你在 PR 页面看 **Files changed** 和 CI，全绿就点 **Squash and merge**，合并后点 **删除分支**。手机上的 GitHub App 也能审核和合并。

## 6. 一个功能怎么走

```
Issue → 认领 → A/B/C 提案 → 你选 → feat 分支 → 规格 → 你确认 → 开发 → PR → CI 全绿 + 你批 → Squash 合并
```

- **提案不是每次都要**：改文字、修小 bug 可以跳过，直接写规格或开 PR。地基类的共享模块（很多 Issue 都依赖它）一定要提案，定错了全部要返工
- CONTRIBUTING.md 里写明小事怎么走：分支除了 `feat/`、`fix/`，再允许 `docs/`、`chore/`，并说明哪些可以跳过提案和规格。OrdBox 第一次测试 PR 时，成员的 Agent 就是因为规则只写了功能流程而停下来问人
- 同时写明 spike 怎么走：先开 Issue（问题、通过标准、限时），负责人点头再开工，结论写回 Issue，代码不合并。OrdBox 第一次 spike 前，Agent 又因为这条没写而停下来问
- **认领**（设 assignee）只是为了不让两个人做同一件事
- 一个功能 = 一个新会话 = 一个分支 = 一个 PR
- 会话记录带名字：`ai/sessions/日期-用户名-主题.md`
- **只有你能改架构**：成员觉得该改，开一个 ADR 的 PR，你批了才算

## 7. 避免互相打架

- 尽量按模块分工，在模块注册表或 Issue 里写上负责人
- PR 要小，每天先同步最新 main 再开工
- 共用密钥放 GitHub Actions Secrets 或密码管理器，绝不发在聊天里
- 每 3–5 个功能主持一次复盘，大家一起审代码也审规则

---

实战记录 👉 [按教程真正跑一遍（2026-12-19）](../ai-journey/2026-12-19-ordbox-field-test.md) · 回到 👉 [README](../../README.zh.md)
