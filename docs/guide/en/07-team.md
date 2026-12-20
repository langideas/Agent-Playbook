# 07 Working as a Team: Bringing Members into the Framework

> This guide comes from a real project, OrdBox: one person laid the foundation, then brought in the first member, and the whole path from onboarding to the first PR was run end to end.

## 1. Lay the foundation before you invite anyone

Finish steps 1–3 of the [02 Quick start](02-quickstart.md): the Org and private main repo, a filled-in `ARCHITECTURE.md` / `AGENTS.md`, the `_example` template and CI. **Don't invite anyone before the foundation is in place**, or every member's agent will build things its own way and the architecture will drift fast.

With a team, create the whole repo matrix (see [04](04-repo-matrix.md)) **at once**, each repo with a README saying what goes there and who can push, so members know where to push at a glance.

## 2. Three things members need

| File | Purpose |
|---|---|
| `CONTRIBUTING.md` | How members get started, how a feature moves, how session logs are named |
| `.github/CODEOWNERS` | Only you can approve changes to the rule files |
| Issue templates + split Issues | Break the current version into small tasks for different people, and mark one that suits a newcomer |

CODEOWNERS example:

```
/ARCHITECTURE.md   @your-username
/AGENTS.md         @your-username
/ai/decisions/     @your-username
/.github/          @your-username
```

Your agent can write all of these for you, each through a feat branch + PR.

## 3. Member permissions (the free plan is enough)

Org → **Settings → Member privileges**:

- Set **Base permissions** to **Read**
- Turn off members creating repos, forking private repos, and deleting repos or changing visibility

Org → **Teams** → create a members team and give it repo roles:

| Repo | Role |
|---|---|
| `xxx-core` | Write |
| `xxx-data`, `xxx-ai-notes` | Write for those who need it |
| `xxx` (public repo), website | Read; only you export or maintain them |

**Never give anyone Admin or Owner**: Admin can turn off protections, delete repos, or make a private repo public.

⚠️ In a free Org, branch protection and "require CODEOWNERS review" aren't enforced on private repos, so anyone with Write can technically push to main. With a small team, rely on the rules + merging yourself; upgrade to GitHub Team as the team grows.

Inviting: Org → **People → Invite member** → role **Member** → add them to the members team.

## 4. The prompt members give their agent: keep it short

The rules already live in the repo, so the prompt only needs to bring the agent to them. **Don't spell out the workflow again in the prompt**: a second copy drifts from the repo's version, and it boxes in the member and their agent.

Members use this at the start of every new session:

```
I'm <github-username>, working on <org>/xxx-core.

First pull the latest main, read CONTRIBUTING.md, ARCHITECTURE.md and AGENTS.md, then look at the Issues and PRs, and tell me where the project stands and what I should take on next.

From there, follow the rules in the repo; if rules conflict or the architecture needs to change, stop and ask me.
```

Before this: the member has accepted the Org invite, and their agent is connected to their own GitHub account.

## 5. Run a test PR first

Before real work starts, have the new member run one test PR that changes no code, to check that branch, commit, CI, review and merge all work:

```
I'm <github-username>. This is only a test of the PR flow in <org>/xxx-core; no product code.

Add a very short session log saying this is a flow test, open a PR following the rules in the repo, and tell me the PR link and the CI result. Don't merge it yourself; wait for @<your-username> to merge.
```

Some agents open PRs as drafts, meaning "not ready for review yet"; just have it mark the PR **Ready for review**. On the PR page, check **Files changed** and CI; if everything is green, click **Squash and merge**, then **Delete branch**. The GitHub mobile app can review and merge too.

## 6. How a feature moves

```
Issue → claim → A/B/C proposal → you pick → feat branch → spec → you confirm → build → PR → CI green + your approval → squash merge
```

- **Not every task needs a proposal**: text edits and small bug fixes can go straight to a spec or a PR. Shared foundation modules (that many Issues depend on) always need one; get them wrong and everything downstream gets redone
- Say in CONTRIBUTING.md how small tasks move: besides `feat/` and `fix/`, allow `docs/` and `chore/` branches, and say which tasks can skip the proposal and spec. On OrdBox's first test PR, the member's agent stopped to ask because the rules only described the feature flow
- Also say how a spike moves: open an Issue first (questions, pass criteria, time limit), start once the owner approves, write the conclusion back into the Issue, and never merge the code. Before OrdBox's first spike, the agent stopped to ask again because this wasn't written down
- **Claiming** (setting the assignee) just keeps two people from doing the same thing
- One feature = one new session = one branch = one PR
- Session logs carry the name: `ai/sessions/date-username-topic.md`
- **Only you change the architecture**: if a member thinks it should change, they open an ADR PR, and it counts only once you approve it

## 7. Avoid stepping on each other

- Split work by module where you can, and note the owner in the module registry or the Issue
- Keep PRs small, and pull the latest main before starting each day
- Shared keys go in GitHub Actions Secrets or a password manager, never in chat
- Every 3–5 features, run a review together: check the code and check the rules

---

Field notes 👉 [Running the guide for real (2026-12-19)](../../ai-journey/en/2026-12-19-ordbox-field-test.md) · Back to 👉 [README](../../../README.md)
