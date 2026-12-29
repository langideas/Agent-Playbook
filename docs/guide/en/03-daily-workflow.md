# 03 Daily Workflow: Protect the Architecture Without Killing Good Ideas

![Propose first, then build](../../images/03-propose-then-build.png)

## One table for everyday use

| Situation | What you do | Which prompt |
|---|---|---|
| You want to add a new feature | New session → proposal mode → pick A/B/C | `ai/prompts/01-propose.md` |
| You've picked an option | **Start another new session** → build mode | `ai/prompts/02-build.md` |
| Fixing a bug | New session, branch `fix/xxx`, you can skip the proposal | `ai/prompts/02-build.md` (say it's a bug fix) |
| You have a bold idea and aren't sure it works | Branch `spike/xxx`, try anything, never merge | Just say "This is a spike, soft defaults don't apply" |
| The AI says the current architecture doesn't fit | Have it draft an ADR; you decide whether to upgrade | `ai/decisions/_TEMPLATE.md` |
| Before every task | Have the AI read the lessons and name the 3 that matter today | `ai/prompts/04-lessons-start.md` |
| After every task | Have the AI turn its mistakes into rules and append them to the lessons | `ai/prompts/05-lessons-end.md` |
| You've built 3–5 features | Clean-up pass: tidy up only, no new features | `ai/prompts/03-review.md` |
| The AI made a mess of your local files | `git switch main`, delete the feat branch, and start over | — |

## Two tiers of rules

![Two tiers of rules](../../images/02-rule-tiers.png)

**To decide which tier a rule belongs to, ask yourself: if it's broken, will the project crash, leak secrets, or become impossible to roll back?**

- Yes → hard red line. Write it in `ARCHITECTURE.md` section 0, and have CI check it automatically where possible (people forget; machines don't)
- No → soft default. Write it in section 6, and let the AI suggest better ways

Hard red lines aren't unchangeable forever. They **can only be changed officially, through an ADR**: with a record, a reason, and the document and template updated to match.

## Key points of proposal mode

A good proposal forces the AI out of old patterns. `01-propose.md` has three key requirements:

1. **It must give option C (design from scratch)**: even if you don't pick it, it exposes blind spots in the current architecture
2. **It must point out "where the existing patterns don't fit"**: this stops the AI from quietly forcing the old approach onto a new problem
3. **Every option must say whether it touches a red line**: so you can see at a glance whether it's safe to go ahead

When you choose, you can:
- Just pick A / B / C
- Have it combine parts of B and C
- Ask for "do B, but log that idea from C as tech debt, and we'll evaluate it at the next review"

## The Golden Path template: copy the structure, not the answers

`features/_example/` shows the AI "what a feature should look like":

| Must copy | Doesn't need to copy |
|---|---|
| Folder structure | Internal algorithms |
| Shape of the public interface | How data is processed |
| Error handling, log format | UI details |
| Where tests go | |

This keeps the structure consistent without making every feature look identical.

## Spikes: a safe place for bold ideas

```bash
git switch -c spike/new-render-engine
# Try anything; soft defaults don't apply (but security red lines like secret keys still do)
```

- Spike branches are **never merged**
- If the idea works → go back to proposal mode and rewrite it properly on a `feat/` branch
- If it needs an architecture change → write an ADR
- Working solo: just tell the agent "this is a spike"; no Issue needed
- Working as a team: open an Issue first with the questions to answer, the pass criteria and a time limit, and start once the owner approves; when done, write the conclusion back into that Issue, and don't merge the code

## Versions and branches

![Branches and releases](../../images/05-branches-releases.png)

- `main` always runs. Even if you're working alone, use PRs
- Write commit messages with Conventional Commits: `feat:` bumps the minor version, `fix:` bumps the patch version, `feat!:` bumps the major version
- release-please automatically writes the CHANGELOG, creates tags, and publishes Releases
- Rolling back: if a feature has a problem, `git revert`; if production breaks, redeploy the previous tag

Full rules in [`template-en/docs/VERSIONING.md`](../../../template-en/docs/VERSIONING.md).

## The lessons file: fewer mistakes every week

The model itself doesn't get smarter. What changes is the rules it reads before each task. The `## Lessons` section at the end of AGENTS.md is its notebook of mistakes:

1. **Before starting**: send `ai/prompts/04-lessons-start.md` so it reads the lessons and names the 3 that matter for today's task
2. **When finished**: send `ai/prompts/05-lessons-end.md` so it turns this session's mistakes and your corrections into one-line rules, and shows you before saving
3. **At review time** (every 3–5 features): merge duplicates and remove outdated ones; turn lessons that keep coming back into locks (check scripts, deny rules), because the AI can still forget a rule written in text
4. **Measure it**: do the same kind of task for a few days and write down one number each day: how many times you corrected it. If the number drops, the lessons file is working

Lessons go in **each project's own** AGENTS.md. Only lessons that apply to every project are worth bringing back to this playbook.

## Preventing "long-run crashes"

Lots of AI-written programs run fine at first and only crash after running for a while. Hard red line #6 is there specifically to prevent this:

- Timers, connections, and file handles must be released
- Caches must have a size limit
- External requests must have a timeout and a retry limit
- Before a major release, run a 30–60 minute soak test and check that memory use and error rates stay stable

---

Next 👉 [04 Repo matrix](04-repo-matrix.md)
