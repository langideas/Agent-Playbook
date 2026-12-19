# 04 仓库矩阵：私有主仓 + 单向导出

![仓库矩阵](../images/04-repo-matrix.png)

## 1. 仓库分工

建一个 GitHub Organization（免费版可以建无限个私有仓库），所有仓库放在同一个 Org 下。

| 仓库 | 可见性 | 内容 | 必需？ |
|---|---|---|---|
| `xxx-core` | 私有 | 完整源代码、全部文档、AI 记录。**唯一真源** | ✅ |
| `xxx` | 公开 | 开源模块、README、License、删减版 ARCHITECTURE.md、公开 CHANGELOG | 要开源时 |
| `xxx-data` / R2 / S3 | 私有 | 完整数据集、素材、大文件 | 数据大时 |
| `xxx-ai-notes` | 公开 | 精选脱敏的 AI 协作经验 | 可选 |
| `<Org名>.github.io` | 公开 | 官网、文档站 | 可选 |

**起名**：一个产品一个 Org，用品牌名；仓库统一用产品名做前缀。多个产品放进同一个 Org 也可以，但免费 Org 的 Actions 额度（每月约 2000 分钟）由所有私有仓共用，所以更推荐分开。

**什么时候建**：一个人做时按“必需？”一列需要时再建；有团队时一次建齐，每个仓放 README 写清放什么、谁能推。

## 2. 私有主仓结构

```
xxx-core/
  ARCHITECTURE.md  AGENTS.md  CLAUDE.md  CHANGELOG.md
  apps/                 可运行应用（web、api……）
  packages/             可复用模块（开源候选）
  features/_example/    Golden Path 样板
  docs/arch/            架构细节
  docs/specs/           功能规格
  docs/VERSIONING.md    版本规则
  ai/prompts/           提示词
  ai/sessions/          会话记录
  ai/decisions/         ADR
  data-sample/          样例数据
  scripts/export-public.sh
  public-manifest.txt  .env.example  .gitignore
```

### 三份文件怎么分工

| 文件 | 管什么 |
|---|---|
| `ARCHITECTURE.md` | **系统是什么**：项目概述、锁定的技术栈、模块划分和依赖方向、目录约定、数据模型、开发规则、AI 工作流程、开源边界、路线图、技术债 |
| `AGENTS.md` | **AI 怎么干活**：几行就够，比如“先读 ARCHITECTURE.md；先出计划再改代码；提交前跑检查”。Claude Code 的 `CLAUDE.md`、Cursor 的规则文件都只指向它（见 [05](05-tools.md)） |
| `ai/decisions/` | **为什么这样**：每次改技术栈或架构，先写决策记录（ADR），再更新 ARCHITECTURE.md |

需求和 ARCHITECTURE.md 冲突时，AI 先把冲突提出来，不自己改架构。

## 3. 公开仓：单向导出

**原则：私有 → 公开，单向流动。** 公开仓不直接开发。

1. `public-manifest.txt` 白名单列出可公开的路径（含删减版 ARCHITECTURE.md：只留开源模块的架构和贡献规则，去掉商业逻辑、部署细节、私有模块）
2. 打 tag 时运行 `scripts/export-public.sh`（或配 GitHub Actions 自动跑），同步到公开仓，使用同一个版本号
3. 外部贡献者的 PR 在公开仓审核，然后**手动合回私有主仓**，再导出

**另一种选择：Open Core**
开源模块直接在公开仓开发，私有仓通过 submodule 或包依赖引用，并锁定版本。适合开源部分很独立、社区贡献多的情况。

| | 单向导出 | Open Core |
|---|---|---|
| 适合 | 刚开始、一个人、开源部分少 | 开源模块独立、外部贡献多 |
| 优点 | 简单，只维护一个真源 | 社区 PR 直接合并 |
| 代价 | 外部 PR 要手动合回 | 两个仓库各自管版本 |

## 4. 什么能公开、什么不能

写在 `ARCHITECTURE.md` 第 9 节：

| 可公开 | 仅私有 |
|---|---|
| `packages/core`、`packages/shared` | `apps/api` 里的商业逻辑 |
| `docs/`（删减版 ARCHITECTURE.md） | `ai/sessions/` 原始记录 |
| `data-sample/` | 完整数据集 |
| | 部署配置、`.env` |

## 5. 数据

- 不进普通 git：GitHub 建议仓库 1 GB 内，单文件超过 100 MB 会被拒绝
- 几 GB 以内：私有仓 + Git LFS（免费额度 10 GiB 存储 + 每月 10 GiB 流量）
- 更大：Cloudflare R2 / AWS S3，仓库只存下载脚本和数据版本号
- 数据集按 `data-vN/` 分版本；公开仓只放 `data-sample/`

## 6. AI 交互记录

- 原始记录只进 `ai/sessions/`，按模板写：目标 → 关键提示词 → AI 方案 → 我改了什么 → 结果/坑
- 会话中产生架构变更时，同步写 ADR 并更新 ARCHITECTURE.md
- 精华脱敏后放公开的 `docs/ai-journey/` 或 `xxx-ai-notes`

## 7. 安全底线

- 私有仓永不直接改成公开；要公开就新建仓导出，或用 `git filter-repo` 清洗历史
- 开启 Secret scanning 和 Push protection（公开仓免费；私有仓需付费的 GitHub Secret Protection）
- `.gitignore` 先写好：`.env`、`data/`、`*.db`、`target/`、`node_modules/`
- 公开仓选好 License：MIT（宽松）/ AGPL（允许商用，但修改后分发或做成网络服务必须公开源码）。只给看不给用的叫 source-available

---

下一步 👉 [05 工具接入](05-tools.md)
