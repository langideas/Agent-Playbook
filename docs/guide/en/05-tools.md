# 05 How to Set Up Different AI Tools

The core idea: **write the rules only once (`AGENTS.md` + `ARCHITECTURE.md`), and each tool's entry file just "points to them"**. That way you never end up with several sets of rules fighting each other.

| Tool | File it reads automatically | What to do |
|---|---|---|
| Claude Code | `CLAUDE.md` | The template already includes `CLAUDE.md`, which just references `@AGENTS.md`. Nothing to change |
| OpenAI Codex | `AGENTS.md` | Works as is |
| Cursor | `.cursor/rules/*.mdc`; newer versions also read `AGENTS.md` | Works as is. On older versions, create `.cursor/rules/project.mdc` with one line: "Follow AGENTS.md and ARCHITECTURE.md" |
| GitHub Copilot | `.github/copilot-instructions.md`; also supports `AGENTS.md` | Same as above: have the entry file point to `AGENTS.md` |
| Other tools / web-based AI | Doesn't read anything automatically | At the start of every session, send: "Read AGENTS.md and ARCHITECTURE.md first, then start" |

> These tools update fast. If your version reads a different file name, go by its official docs. The principle stays the same: one set of rules, many entry points.

## Three things to do no matter which tool you use

1. **One feature, one new session**: the longer the context, the more likely the AI forgets the rules
2. **State the mode at the start of the session**: "This is proposal mode, don't write code" or "This is build mode, follow the approved spec"
3. **Before the session ends, have it write an `ai/sessions/` note**: next time, you can have the new session read the latest notes first to pick up where you left off

## You can write prompts in your own language

All the templates and prompts work in any language, so you can write prompts in your own language. For code, file names, and commit messages, English is recommended (better compatibility with tools). You can add a line like this to `AGENTS.md`:
"Talk to me in [your language]; write code, comments, and commit messages in English."

---

Next 👉 [06 FAQ](06-faq.md)
