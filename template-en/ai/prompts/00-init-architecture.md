# 00 Set the architecture (use once, before the project starts)

> How to use: start a new session, copy everything below, and replace <my project idea> at the end with your description (in plain words, any language).

---

We won't write any code yet. Let's only discuss the overall technical architecture of this project.

Please go in this order:
1. First ask me 3–5 questions that most affect the architecture (target users, where it runs, data volume, whether it will be open source, budget, etc.), and wait for my answers
2. Give me 2–3 technical options. For each one, clearly cover: tech stack, pros, cons, how beginner-friendly it is, and how hard it will be to extend later
3. Explain in plain language — I have no coding background
4. Once I choose, fill in the ARCHITECTURE.md template in the repo:
   - Section 0 hard red lines: keep the template's 8 rules, and replace [N] with a specific number
   - Section 1 project overview, section 2 tech stack (with version numbers), section 3 module registry and extension points
   - Fill in whatever else you can; for anything uncertain, keep the placeholder and tell me
5. Replace [pnpm check] in AGENTS.md with this project's real check command
6. Keep the whole document under 200 lines; put details in docs/arch/
7. Finally, list every [ ] placeholder that is still unfilled

From now on, all development, new features, and changes in this project must follow this architecture document.

<my project idea>
