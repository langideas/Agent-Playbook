# 05 不同 AI 工具怎么接入

核心思路：**规则只写一份（`AGENTS.md` + `ARCHITECTURE.md`），各工具的入口文件只负责“指过去”**，避免多份规则互相打架。

| 工具 | 它会自动读的文件 | 怎么做 |
|---|---|---|
| Claude Code | `CLAUDE.md` | 模板已附带 `CLAUDE.md`，内容是 `@AGENTS.md` 引用，不用改 |
| OpenAI Codex | `AGENTS.md` | 直接可用 |
| Cursor | `.cursor/rules/*.mdc`，新版也读 `AGENTS.md` | 直接可用；老版本可建 `.cursor/rules/project.mdc`，写一句“遵守 AGENTS.md 和 ARCHITECTURE.md” |
| GitHub Copilot | `.github/copilot-instructions.md`，也支持 `AGENTS.md` | 同上，入口文件里指向 `AGENTS.md` |
| 其他工具 / 网页版 AI | 不会自动读 | 每次会话开头发：“先读 AGENTS.md 和 ARCHITECTURE.md，再开始” |

> 工具更新很快，如果你的工具版本读取的文件名不一样，以它的官方文档为准；原则不变：一份规则，多个入口。

## 不管用哪个工具，都要做的三件事

1. **一个功能一个新会话**：上下文越长，AI 越容易忘规则
2. **会话开头明确说模式**：“这是提案模式，不要写代码” 或 “这是开工模式，按已确认的规格做”
3. **会话结束前让它写 `ai/sessions/` 记录**：下次新会话可以让它先读最近的记录接上进度

## 用中文写提示词完全没问题

所有模板和提示词都可以用中文。代码、文件名、提交信息建议用英文（工具链兼容更好），可以在 `AGENTS.md` 里加一句：
“和我交流用中文；代码、注释、提交信息用英文。”

---

下一步 👉 [06 常见问题](06-faq.md)
