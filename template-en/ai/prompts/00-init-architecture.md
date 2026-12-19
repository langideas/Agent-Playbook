# 00 Set the architecture (use once, before the project starts)

> How to use: start a new session, copy everything below, and replace <my project idea> at the end with your description (in plain words, any language).

---

We won't write any code yet. Let's only discuss the overall technical architecture of this project.

Please go in this order:
1. First ask me 3–5 questions that most affect the architecture (target users, where it runs, data volume, budget, solo or with a team, whether it will be open source and under which license: MIT / AGPL / source-available, read-only), and wait for my answers
2. Give me 2–3 technical options. For each one, clearly cover: tech stack, pros, cons, how beginner-friendly it is, and how hard it will be to extend later
3. Explain in plain language — I have no coding background
4. Once I choose, fill in the ARCHITECTURE.md template in the repo:
   - Section 0 hard red lines: keep the template's 8 rules, and replace [N] with a specific number
   - Section 1 project overview, section 2 tech stack (with version numbers), section 3 module registry and extension points
   - Fill in whatever else you can; for anything uncertain, keep the placeholder and tell me
5. Plan the repo matrix (after the architecture is settled; keep working in the current folder, no need to create repos yet):
   - Following docs/guide/en/04-repo-matrix.md in Agent-Playbook, recommend which repos we need based on my answers, and write them in ARCHITECTURE.md section 9
   - The private main repo xxx-core is required; the rest as needed: xxx public repo, xxx-data, xxx-ai-notes, <org>.github.io
   - Solo: mark the ones not needed yet as "later". With a team: create them all at once, each with a README saying what goes there and who can push
   - Naming: one Org per product, the Org uses the brand name, every repo starts with the product name; give me 2–3 names that aren't taken yet
   - I choose the names. Before creating an Org or repo, or renaming one, list the final names and wait until I clearly say "create"; a question from me is not a yes
   - I create the Org myself on the website (Free plan); once it exists, remind me to give your GitHub tool access to it
   - Once the repos exist, update ARCHITECTURE.md section 9 with the real repo list, then push the current folder to xxx-core
6. Replace [pnpm check] in AGENTS.md with this project's real check command
7. Keep the whole document under 200 lines; put details in docs/arch/
8. Finally, list every [ ] placeholder that is still unfilled

From now on, all development, new features, and changes in this project must follow this architecture document.

<my project idea>
