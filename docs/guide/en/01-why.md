# 01 Why You Need This

## Problem 1: Architecture drift

![Architecture drift](../../images/01-architecture-drift.png)

While building projects with AI, I noticed something: maybe because its context memory is limited, it doesn't remember the whole project.

At the start you ask it to build the project on a certain code architecture, and the first version is great. But later, when you ask it to add a feature or change one part, it drifts away from the original architecture and tech choices and does things in a different, inconsistent way: it switches to another library, writes code in another style, or rebuilds a helper function that already exists.

The result:

- Every change makes things a little messier, and the more you change, the closer it gets to collapse
- The app runs at first, but after a few rounds of new features, one day the whole thing breaks
- A project with a great first version ends up abandoned, all that effort is wasted, and you burn a pile of tokens too

**My fix: decide the architecture first, then lock it into the repo.**

1. Before writing any code, talk through the overall technical architecture with the AI
2. Once it's decided, have the AI write it up as `ARCHITECTURE.md` and put it in the repo
3. Set the rule: from now on, all development, new features, and changes follow this document
4. Before every task, tell the AI: "Read ARCHITECTURE.md first, then start"

> This isn't a prompt trick. It's a programming strategy. The AI needs a map of the project, not just instructions.

## Problem 2: Rules that are too strict make the AI copy old patterns

After I shared the method above, someone in the comments raised a great point:

> If the document locks the rules down, the AI becomes too "predictable". It just copies old patterns and misses better solutions.

This is a real trade-off: **stability vs. creativity**. The document keeps the structure stable, but if everything is set in stone, the AI won't dare suggest new ideas, and the project stays stuck at what you knew on day one.

My answer: **don't give up the document. Make it layered, and let it grow.**

![Two tiers of rules](../../images/02-rule-tiers.png)

| Mechanism | What it does | Where it lives |
|---|---|---|
| **Hard red lines** | Lock only the things that would truly break the project (tech stack, module boundaries, secrets, tests, releasing resources). Enforced by CI; can only be changed through an ADR | `ARCHITECTURE.md` section 0 |
| **Soft defaults** | Style, file length, and how the template works inside are only recommendations. If there's a better way, the AI can suggest it, but it has to propose first | `ARCHITECTURE.md` section 6 |
| **Proposal mode** | For every new feature, the AI first gives three options: A keep the current approach / B blend / C redesign, and points out where the existing patterns don't fit. You choose | `ai/prompts/01-propose.md` |
| **Spike branches** | Bold ideas get prototyped on `spike/xxx`, where soft defaults don't apply. Never merged; if the idea works, it gets rewritten properly | `docs/VERSIONING.md` |
| **ADR upgrade path** | Once a good idea is proven, officially change the architecture: write an ADR → update the document (architecture version +1) → update the template and CI to match | `ai/decisions/` |
| **Regular reviews** | Every 3–5 features, check not only whether the code has drifted, but also whether the rules themselves are out of date | `ARCHITECTURE.md` section 12 |

In one line: **the document guards the foundation, proposals bring the creativity, and ADRs turn good ideas into the new foundation.**

My own habit: every time, I have the AI suggest new ideas first and give me a proposal to pick from. When it makes sense, I have it blend the original architecture with the new idea (option B). Once I've confirmed it follows my rules, then it starts building.

## Problem 3: How to split your repos

As a project grows, code, datasets, modules you want to open-source, AI session notes, and secret settings all end up mixed in one repo. When you want to open-source it, you're afraid to make it public, and once the data gets big, git won't even push.

The fix is a **repo matrix**: one private main repo is the single source of truth, it exports one way to a public repo using a whitelist, and data is stored separately. Details in [04 Repo matrix](04-repo-matrix.md).

---

Next 👉 [02 Step-by-step guide](02-quickstart.md)
