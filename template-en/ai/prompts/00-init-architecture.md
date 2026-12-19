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
5. Plan the repo matrix: based on my answers about open source and data volume, recommend which repos this project needs, and write them in ARCHITECTURE.md section 9
   - The private main repo xxx-core is required (single source of truth; all development happens here)
   - As needed: xxx public repo (one-way export), xxx-data or object storage (large data), xxx-ai-notes (sharing what you learned), <org>.github.io (website)
   - Mark the ones not needed yet as "later"; don't create them all up front
   - I create the GitHub Organization myself on the website; if you have a terminal, tell me the gh commands to create the repos and wait for my OK before running them
6. Replace [pnpm check] in AGENTS.md with this project's real check command
7. Keep the whole document under 200 lines; put details in docs/arch/
8. Finally, list every [ ] placeholder that is still unfilled

From now on, all development, new features, and changes in this project must follow this architecture document.

<my project idea>
