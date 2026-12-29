# 03 Periodic review (use once every 3–5 features)

> How to use: start a new session. This round is cleanup only, no new features.

---

[Review mode: do not add any new features]

First read ARCHITECTURE.md, AGENTS.md, and the most recent entries in ai/sessions/ and ai/decisions/.

Review the whole repo against ARCHITECTURE.md and produce a report:
1. Code drift: where module boundaries, the tech stack, or the golden path example structure aren't being followed
2. Duplicate code: which utility functions/logic have been written more than once and should be merged into packages/shared
3. Dead code and unused dependencies
4. Resource risks: timers/connections that are never released, caches with no size limit, requests with no timeout
5. The rules themselves: which hard red lines or soft defaults are outdated or slowing development, and how to change them (draft an ADR if needed)
6. Tech debt: update section 11 of ARCHITECTURE.md
7. Lessons: tidy ## Lessons in AGENTS.md, merge duplicates and remove outdated ones; for lessons that keep coming back, suggest a check script or a deny rule that enforces them

Give me the report first. After I confirm, clean things up one by one on a refactor/<topic> branch.
