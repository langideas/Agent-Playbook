# 06 FAQ

**Q: I'm just building a small tool. Do I really need all this?**
No. The minimum version only needs three things: `ARCHITECTURE.md` (fill in the red lines, overview, tech stack, and module table), `AGENTS.md`, and the habit of "read the docs before you start". Add the repo matrix, export, LFS, and the rest once the project grows.

**Q: If the rules are locked down, won't the AI just copy old patterns?**
That's exactly what the second part of this guide solves: hard red lines only lock the things that would break the project, and everything else is a soft default. Every feature starts with three options, A/B/C, and C must be "design from scratch". Bold ideas go on `spike/` branches. Good ideas get upgraded into the new architecture through an ADR. Details in [01 Why](01-why.md) and [03 Daily workflow](03-daily-workflow.md).

**Q: What if the AI still starts writing code without reading the docs?**
1. Make sure the entry file (`CLAUDE.md` etc.) is in the repo's root folder
2. Make your first message in the session clear: "Read AGENTS.md and ARCHITECTURE.md first, then summarize the red lines in three sentences before you start"
3. Let CI be the safety net: any rule that really matters should become an automatic check

**Q: ARCHITECTURE.md keeps getting longer. What do I do?**
Keep it under 200 lines. Move details to `docs/arch/`, and leave only conclusions and links in the main file. The AI also "skims past" things in long files.

**Q: I don't understand CI, and the tool names in section 8 mean nothing to me.**
You don't need to understand them. Send section 8 to the AI and say: "Set up these checks in GitHub Actions for our tech stack, and tell me in plain words what problem each check prevents."

**Q: Do I need PRs even if I'm working alone?**
I'd recommend it. A PR lets CI check everything automatically before merging, and a squash merge means each feature is just one commit on main, so if something goes wrong, one `git revert` undoes it.

**Q: What I built on a spike branch is great. Can I merge it directly?**
No. Spikes ignore the soft defaults, so the code is usually messy. Once you've proven it works, go back to proposal mode and rewrite it properly on a `feat/` branch.

**Q: Which License should I use for open source?**
If you want others to use it freely: MIT. If you want anyone who modifies it to publish their changes too (even when they only run it as a network service): AGPL. It doesn't forbid commercial use. If you only want people to read the code but not copy or use it: that's source-available, not open source, so don't mix the two up when you talk about your project.

**Q: The public repo got an outside PR. What now?**
Review it in the public repo → apply the changes by hand to the private main repo → release and export as usual. Don't develop directly in the public repo, or the two will drift apart.

**Q: Can I use this guide in my commercial project?**
Yes. It's MIT licensed, so use it however you like.

---

Next 👉 [07 Working as a team](07-team.md)
