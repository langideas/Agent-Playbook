# AGENTS.md

Before starting: read ARCHITECTURE.md, docs/VERSIONING.md, features/_example/ and the ## Lessons section at the end of this file; never repeat a mistake listed there
New features start with a proposal: give A Keep / B Blend / C Redesign, point out where existing patterns don't fit, and wait for me to choose
Hard red lines can never be bypassed; for soft defaults, if you see a better way, propose it — don't silently follow or silently change them
Once chosen: on a feat/xxx branch, write the docs/specs/ spec first, and wait for my confirmation before writing code (small things like text edits or small bug fixes can skip the proposal and spec and go straight to a PR on a docs/ or fix/ branch; ask me first)
Writing code: follow the structure of _example (no need to copy its internals); don't touch files outside the spec; don't add dependencies
Commits: Conventional Commits, one thing per commit
Before finishing: run [pnpm check] and make sure everything passes
Wrap-up: turn every mistake you made and every correction I gave into one short rule and append it to ## Lessons (no duplicates; show me before saving); write ai/sessions/; if the architecture changed, write an ADR + update ARCHITECTURE.md + sync _example
Repos: develop only in the private main repo xxx-core; the public repo is updated only via scripts/export-public.sh; full data never goes into git, commit only data-sample/
If rules conflict: stop and ask me — don't work around them on your own

## Lessons
<!-- The agent appends one line per lesson after each task, e.g. Never edit code directly on main. Clean up during the review every 3–5 features. -->
