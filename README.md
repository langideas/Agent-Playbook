# Agent Playbook · Keep your AI on the architecture without killing good ideas

[![License: MIT](https://img.shields.io/badge/license-MIT-yellow)](LICENSE) [![Companion: OrdCat](https://img.shields.io/badge/companion-OrdCat-blue)](https://github.com/langideas/OrdCat) [![X: @LangIdeas](https://img.shields.io/badge/X-%40LangIdeas-black?logo=x)](https://x.com/LangIdeas)

English · [中文](README.zh.md)

> Your AI forgets. Your repo doesn't.
> A copy-paste project skeleton for people who build products with AI agents and no coding background: an architecture doc, an AI workflow, a repo matrix and versioning rules.

I'm [@LangIdeas](https://x.com/LangIdeas). I have zero coding background and built OrdCat entirely with an AI agent. This playbook is what I learned the hard way. It solves three problems:

| Problem | What the playbook does | Read more |
|---|---|---|
| **Architecture drift**: the AI's context is limited, so each new feature brings a new library or pattern until the project falls apart | Decide the architecture first, save it as `ARCHITECTURE.md`, and make the AI read it before every task | [01 Why](docs/guide/en/01-why.md) |
| **Too rigid**: strict rules make the AI copy old patterns and miss better solutions | Two tiers of rules (hard red lines / soft defaults) + propose A/B/C before building + `spike/` branches + a doc that grows with the project | [03 Daily workflow](docs/guide/en/03-daily-workflow.md) |
| **How to split repos**: code, data, open parts and AI notes all mixed together | One private repo is the single source of truth; a whitelist exports to the public repo; data goes to LFS or object storage | [04 Repo matrix](docs/guide/en/04-repo-matrix.md) |

![Architecture drift](docs/images/01-architecture-drift.png)

## In 30 seconds

```
Before coding     Discuss the architecture with the AI → ARCHITECTURE.md → commit it
Every feature     Proposal mode (A keep / B blend / C redesign, you choose)
                  → Build mode (fresh session: spec → feat branch → checks green → session log → squash PR)
Architecture move Write an ADR → update ARCHITECTURE.md (version +1) → sync the example and CI
Every task        Start: read ## Lessons in AGENTS.md → End: append new lessons from mistakes and corrections
Every 3–5 features Clean-up pass: check the code for drift, and check the rules for being outdated
```

![Strict where it matters, free where it helps](docs/images/02-rule-tiers.png)

![Propose first, then build](docs/images/03-propose-then-build.png)

## Fastest start: send this to your AI agent

In a new project, send this as your first message (replace the last line with your idea). The agent copies the template into your project, so the rules become files it reads at the start of every task.

> Just showing the AI the diagrams or the link isn't enough: diagrams are for humans, and a link is forgotten by the next session.

```
Don't write any product code yet.

1. Clone https://github.com/langideas/Agent-Playbook and copy everything in its template-en/ folder (including hidden files starting with .) into this project's root, then delete the cloned temp folder.
2. Read docs/guide/en/02-quickstart.md and docs/guide/en/04-repo-matrix.md in that repo to learn the whole workflow and the repo matrix (this project is the private main repo, xxx-core).
3. Follow ai/prompts/00-init-architecture.md: first work out the architecture with me in this folder and fill in ARCHITECTURE.md and AGENTS.md, then plan the repo matrix; wait for me to confirm names before creating the Org or any repo.
4. From now on, all work on this project follows AGENTS.md and ARCHITECTURE.md.

My project idea: <your idea here>
```

Works with agents that have a terminal (Claude Code, Codex, Cursor and similar). A web chat AI can't clone repos, so use the manual steps below.

## Quick start

1. Copy everything in [`template-en/`](template-en/) into your new project's root.
2. Send [`template-en/ai/prompts/00-init-architecture.md`](template-en/ai/prompts/00-init-architecture.md) to your AI and let it fill in `ARCHITECTURE.md` with you.
3. Have the AI build one tiny feature in `features/_example/` and set up CI checks.
4. For every new feature: send the [propose prompt](template-en/ai/prompts/01-propose.md), pick an option, then open a fresh session with the [build prompt](template-en/ai/prompts/02-build.md).

Full step-by-step guide 👉 **[02 Quick start](docs/guide/en/02-quickstart.md)** · also: [03 Daily workflow](docs/guide/en/03-daily-workflow.md) · [04 Repo matrix](docs/guide/en/04-repo-matrix.md) · [05 Tools](docs/guide/en/05-tools.md) · [06 FAQ](docs/guide/en/06-faq.md) · [07 Teams](docs/guide/en/07-team.md) · [Field notes](docs/ai-journey/en/2026-12-19-ordbox-field-test.md). Diagrams are bilingual. Chinese templates live in `template/`.

![Repo matrix](docs/images/04-repo-matrix.png)

## License

[MIT](LICENSE). Issues and PRs welcome. Tell me how you use it: [@LangIdeas](https://x.com/LangIdeas).
