# Field Notes: Running the Guide for Real (2026-12-19)

> The day after publishing this guide, I followed it from zero on a new project, OrdBox: set the architecture with an agent, created the Org and repo matrix, set up the team, brought in the first member, and got the first PR merged. Below are the real problems I hit along the way, and what changed in the guide because of them.

## The path

```
kickoff prompt → architecture (picked option A) → Org + 6 repos → template + CI
→ CODEOWNERS / CONTRIBUTING / split Issues → member permissions → invite
→ member's agent onboards → test PR → merged from my phone
```

## Problems and fixes

| # | Problem | Why | Fix |
|---|---|---|---|
| 1 | The agent never brought up the repo matrix; I had to ask | The matrix was only in the human guides, not in the files the agent reads | Added it to AGENTS.md, the 00 prompt, and ARCHITECTURE.md section 9 |
| 2 | Org first, or architecture first? | Guide 02 said Org first; the kickoff prompt said architecture first | One order: architecture locally, then Org and repos; both orders explained |
| 3 | Naming the Org took 5 rounds | No naming rules | One Org per product, brand name, one repo prefix |
| 4 | While I was still asking "why this name?", the agent had already created the Org | It took my question as a yes | List final names before creating or renaming anything, and wait for a clear "create"; a question is not a yes |
| 5 | The agent said to create repos later, but I had a team joining | The guide didn't separate solo and team | Solo: create as needed. Team: create all at once, each with a README |
| 6 | The license came up only at the very end | The 00 questions only asked "open source or not" | First-round questions now include team size and license |
| 7 | After the Org was created, the agent couldn't push | Its GitHub tool had no access to the new Org | Reminder to grant the agent access once the Org exists |
| 8 | After the repos existed, the list never went back into the architecture doc | No such step | Update section 9 right after creating repos |
| 9 | My prompts for members were long and step-by-step | I was rewriting the workflow inside the prompt | Cut to 3 lines: the rules live in the repo; the prompt only points the agent to them |
| 10 | On the test PR, the member's agent stopped: "this isn't a feature, how should it go?" | The rules only covered features, with only feat/ and fix/ branches | Added docs/ and chore/ branches; text edits, small fixes and tests can skip proposal and spec (CONTRIBUTING and AGENTS both updated) |
| 11 | The PR was a draft and couldn't be merged | The agent opens draft PRs by default | Have it mark the PR Ready for review |

## What I learned

- **An agent only knows the files it reads.** A rule in the tutorial but not in AGENTS.md or the prompts doesn't exist for the agent.
- **A stop isn't a bug; it's the rules working.** When the member's agent hit a case the rules didn't cover, it stopped and asked a human. That's exactly what we want.
- **Shorter prompts are better.** Keep the rules in the repo, and members and their agents get room to work.
- **The free GitHub plan is enough to start**; branch protection just isn't enforced on private repos, so rely on the rules and merge yourself.

Details 👉 [07 Working as a team](../../guide/en/07-team.md)
