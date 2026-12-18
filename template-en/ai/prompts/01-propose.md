# 01 Proposal mode (use this first for every new feature)

> How to use: start a new session and replace <feature description> with the feature you want. This round is for thinking only, no code.

---

[Proposal mode: do not write any code, do not change any files]

First read ARCHITECTURE.md, AGENTS.md, features/_example/, and the modules related to this feature.

I want to build: <feature description>

Give me three options:
- A Keep: how to do it entirely within the existing architecture
- B Blend: how to combine the existing architecture with new ideas you think are better
- C Redesign: how you would do it if starting from scratch, free of the existing architecture

For each option, cover:
1. How to do it (which module it belongs to, which files change, whether new dependencies are added)
2. Advantages
3. Costs and risks
4. Whether it touches any hard red line (go through them one by one)
5. Impact on existing code and features

Finally:
- Clearly point out where the existing architecture/patterns "don't fit" this feature or "could be better" — don't silently follow them, and don't silently change them
- Give your recommendation and the reasons
- Wait for me to choose; do not start writing code
