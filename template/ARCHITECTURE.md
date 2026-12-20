# ARCHITECTURE.md

> 项目技术蓝图与开发规则。AI 在规划、写代码、重构前必须先读本文件。
> 架构版本：v1（对应代码 v0.1.0） · 最后更新：YYYY-MM-DD
> 本文件控制在 200 行内；细节放 `docs/arch/`。版本与发布规则见 `docs/VERSIONING.md`。

## 0. 规则分级（先读）
- **硬红线**：不可绕过，只能通过 ADR（`ai/decisions/`）修改，由 CI 强制。
- **软默认**：推荐做法。有更好的方案可以**先提案**，不要默默套用，也不要默默改变。

### 硬红线
1. 不引入技术栈（第 2 节）以外的框架/库；新增依赖须在规格中说明并经确认
2. 遵守模块依赖方向（第 3 节），禁止循环依赖，web 层不直连数据库
3. 密钥只从环境变量读取；代码、日志、提交中不出现真实密钥或用户数据
4. 不为让测试通过而修改或删除测试
5. 不改动规格（`docs/specs/`）以外的文件；单次改动超过 [N] 个文件先拆任务
6. 定时器、连接、文件句柄必须释放；缓存必须有上限；外部请求必须有超时与重试上限
7. 不复制已有工具函数，先搜索 `packages/shared`
8. 不直接推送 main，不 force push

## 1. 项目概述
- 一句话定位：[xxx 是一个……的工具/应用]
- 目标用户：[谁在用]
- MVP 核心功能：1. [功能 A]  2. [功能 B]
- 明确不做：[……]

## 2. 技术栈（硬红线，改动需 ADR）
| 层 | 选型 | 版本 | 备注 |
|---|---|---|---|
| 前端 | [Next.js / Vue] | [x.y] | |
| 后端 | [Rust Axum / Node] | [x.y] | |
| 数据库 | [PostgreSQL / SQLite] | | 迁移工具：[sqlx / prisma] |
| 存储 | [Cloudflare R2] | | 大文件、数据集 |
| 部署 | [Vercel / VPS + Docker] | | |
| 包管理 | [pnpm / cargo] | | 禁止混用 |

## 3. 系统结构
```
[客户端] → [后端 API] → [数据库]
              ↘ [对象存储]
              ↘ [第三方服务]
```
### 模块注册表
| 模块 | 职责 | 对外接口 | 允许依赖 |
|---|---|---|---|
| `apps/web` | 页面与交互 | 路由页面 | packages/shared, API 客户端 |
| `apps/api` | 业务编排、鉴权 | HTTP API（schema 见 docs/arch/api.md） | packages/core, packages/shared |
| `packages/core` | 纯业务逻辑，无 IO，可开源 | 函数/类型 | packages/shared |
| `packages/shared` | 类型、常量、工具 | 类型/工具函数 | 无 |

新功能必须归入已有模块；需要新模块时在提案中申请。

### 扩展点
- 新增接口：`apps/api/routes/<feature>/`
- 新增业务逻辑：`packages/core/features/<feature>/`
- 新增页面：`apps/web/app/<feature>/`

## 4. 目录约定
```
ARCHITECTURE.md  AGENTS.md  CLAUDE.md  CHANGELOG.md
apps/            可运行应用
packages/        可复用模块（开源候选）
features/_example/  参考样板（Golden Path）
docs/arch/       架构细节   docs/specs/  功能规格   docs/VERSIONING.md
ai/prompts/  ai/sessions/  ai/decisions/
data-sample/     样例数据（完整数据在对象存储）
scripts/         构建、导出、数据下载
public-manifest.txt  .env.example
```

## 5. 数据模型（核心实体）
| 实体 | 关键字段 | 说明 |
|---|---|---|
| User | id, email, created_at | |
| [Item] | id, owner_id, ... | |
- 迁移文件只增不改，禁止手改线上库。
- 数据集按 `data-vN/` 分版本，当前使用：[data-v1]

## 6. 开发规则（软默认）
- 风格：[TypeScript strict / Rust clippy 无警告]；文件 kebab-case，类型 PascalCase，变量 camelCase
- 单文件建议 ≤ [300] 行，函数保持单一职责
- 统一错误处理与日志格式，参照 `features/_example/`
- 新增核心逻辑带单元测试；核心流程有冒烟测试
- 提交前：`[pnpm check]` 或 `[cargo clippy -- -D warnings && cargo test]`

### 样板说明（features/_example/）
- 必须照抄：目录结构、对外接口形状、错误处理、日志、测试位置
- 不必照抄：内部算法、数据处理方式、UI 细节

## 7. AI 工作流程
**提案模式**（只想不写代码）
1. 读本文件、相关模块和 `_example`
2. 给出 A 沿用现有架构 / B 现有架构+新思路融合 / C 从零设计会怎么做
3. 每个方案写：优势、代价、是否触碰红线、对现有代码影响；指出现有模式不适合之处
4. 等我选定

**开工模式**（新会话）
1. 按选定方案写 `docs/specs/YYYY-MM-DD-功能名.md`，等我确认
2. 在 `feat/xxx` 分支小步实现，每步可运行
3. 跑全部检查通过
4. 写 `ai/sessions/YYYY-MM-DD-主题.md`：目标、改动、坑
5. 架构有变：写 ADR → 更新本文件（架构版本 +1）→ 同步 `_example`、脚手架、CI 规则

**实验**：大胆想法在 `spike/xxx` 做原型，可暂不守软默认；spike 永不合并，验证后按规范重写。团队项目里 spike 先开 Issue（问题、通过标准、限时），负责人点头再开工，结论写回 Issue。

## 8. 机器强制清单（CI 必须通过）
- 模块边界：[dependency-cruiser / eslint-plugin-boundaries / cargo workspace]
- 依赖审核：[依赖白名单脚本 / cargo-deny]
- 死代码与无用依赖：[knip / cargo-machete]
- 类型与风格：[tsc strict + eslint / clippy + rustfmt]
- 复杂度与文件长度：[eslint max-lines, complexity / clippy]
- 接口契约测试：[zod / OpenAPI / serde]
- 冒烟测试：[Playwright / 集成测试]
- 提交格式：commitlint（见 VERSIONING.md）
- 大版本前：浸泡测试 30–60 分钟（内存、错误率）

## 9. 仓库矩阵与开源边界
- 仓库（同一个 GitHub Organization 下）：`xxx-core` 私有主仓，唯一真源 · [`xxx` 公开仓 / `xxx-data` / `xxx-ai-notes` / `<Org名>.github.io`：需要 / 以后再建]
- 流向：私有 → 公开，单向导出；公开仓不直接开发
- 可公开：`packages/core`、`packages/shared`、`docs/`、`data-sample/`
- 仅私有：`apps/api` 商业逻辑、`ai/sessions/` 原始记录、完整数据、部署配置
- 导出清单：`public-manifest.txt`（公开仓收到删减版 ARCHITECTURE.md：只留开源模块的架构和贡献规则，去掉商业逻辑、部署细节、私有模块）

## 10. 路线图
- [ ] v0.1 MVP：[功能 A、B]
- [ ] v0.2：[……]
- [ ] v1.0：[……]

## 11. 技术债与待迁移
- [问题 / 待迁移到新模式的旧代码] — 计划在 [版本] 处理

## 12. 定期复盘（每 3–5 个功能）
- 对照本文件审查仓库：偏离、重复代码、死代码，只整理不加功能
- 审查规则本身：哪些约束已过时或阻碍开发
