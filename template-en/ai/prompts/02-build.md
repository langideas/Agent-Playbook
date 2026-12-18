# 02 Build mode (after choosing an option, use this in a new session)

> How to use: start a new session. Replace <feature name> and <chosen option>, and paste in the details of the option you chose from the previous proposal.

---

[Build mode]

First read ARCHITECTURE.md, AGENTS.md, docs/VERSIONING.md, features/_example/.

Feature: <feature name>
The option I chose: <A / B / C, plus key points>

Please follow these steps in order:
1. Using docs/specs/_TEMPLATE.md, write docs/specs/YYYY-MM-DD-<feature name>.md, then stop and wait for my confirmation
2. After I confirm, create the branch feat/<feature name>
3. Implement in small steps, each one runnable; follow the structure of features/_example/, no need to copy its internals
4. Only change files listed in the spec; don't add dependencies beyond the spec
5. Use Conventional Commits, one thing per commit
6. Run all checks; every one must pass. Never change or delete tests just to make them pass
7. Write ai/sessions/YYYY-MM-DD-<topic>.md
8. If you find along the way that the architecture must change: stop and tell me, draft an ADR, and don't work around the red lines on your own

When done, tell me: what changed, how to verify it, and any remaining risks.
