# 04 Repo Matrix: One Private Main Repo + One-Way Export

![Repo matrix](../../images/04-repo-matrix.png)

## 1. What each repo is for

Create a GitHub Organization (the free plan lets you create unlimited private repos) and put all your repos under that one Org.

| Repo | Visibility | Contents | Required? |
|---|---|---|---|
| `xxx-core` | Private | All source code, all docs, AI notes. **The single source of truth** | ✅ |
| `xxx` | Public | Open-source modules, README, License, a trimmed ARCHITECTURE.md, public CHANGELOG | When you open-source |
| `xxx-data` / R2 / S3 | Private | Full datasets, assets, large files | When data gets big |
| `xxx-ai-notes` | Public | Selected, scrubbed lessons from working with AI | Optional |
| `<org-name>.github.io` | Public | Website, docs site | Optional |

**Naming**: one Org per product, named after the brand; every repo starts with the product name. You can put several products in one Org, but a free Org's Actions minutes (about 2,000 a month) are shared by all its private repos, so separate Orgs are the better default.

**When to create them**: solo, create each repo when the "Required?" column says you need it; with a team, create them all at once, each with a README saying what goes there and who can push.

## 2. Private main repo structure

```
xxx-core/
  ARCHITECTURE.md  AGENTS.md  CLAUDE.md  CHANGELOG.md
  apps/                 runnable apps (web, api...)
  packages/             reusable modules (open-source candidates)
  features/_example/    Golden Path template
  docs/arch/            architecture details
  docs/specs/           feature specs
  docs/VERSIONING.md    versioning rules
  ai/prompts/           prompts
  ai/sessions/          session notes
  ai/decisions/         ADRs
  data-sample/          sample data
  scripts/export-public.sh
  public-manifest.txt  .env.example  .gitignore
```

### How the three files split the work

| File | What it covers |
|---|---|
| `ARCHITECTURE.md` | **What the system is**: overview, locked tech stack, modules and dependency direction, folder conventions, data model, dev rules, AI workflow, open-source boundary, roadmap, tech debt |
| `AGENTS.md` | **How the AI works**: a few lines, like "read ARCHITECTURE.md first; plan before changing code; run checks before committing". Claude Code's `CLAUDE.md` and Cursor's rules file just point to it (see [05](05-tools.md)) |
| `ai/decisions/` | **Why it is this way**: every stack or architecture change gets a decision record (ADR) first, then ARCHITECTURE.md is updated |

When a request conflicts with ARCHITECTURE.md, the AI raises the conflict first and never changes the architecture on its own.

## 3. Public repo: one-way export

**The rule: private → public, flowing one way only.** No development happens directly in the public repo.

1. `public-manifest.txt` is a whitelist of paths that can be made public (including a trimmed ARCHITECTURE.md: only the open modules' architecture and contribution rules, without business logic, deployment details, or private modules)
2. When you create a tag, run `scripts/export-public.sh` (or set up GitHub Actions to run it automatically) to sync to the public repo, using the same version number
3. Outside contributors' PRs are reviewed in the public repo, then **merged back into the private main repo by hand**, and exported again

**Another option: Open Core**
Develop the open-source modules directly in the public repo, and have the private repo pull them in as a submodule or package dependency, pinned to a version. This suits cases where the open-source part is very independent and gets lots of community contributions.

| | One-way export | Open Core |
|---|---|---|
| Best for | Just starting out, working solo, small open-source part | Independent open-source modules, many outside contributions |
| Pros | Simple, only one source of truth to maintain | Community PRs merge directly |
| Costs | Outside PRs must be merged back by hand | Each repo manages its own versions |

## 4. What can be public and what can't

Write this in `ARCHITECTURE.md` section 9:

| Can be public | Private only |
|---|---|
| `packages/core`, `packages/shared` | Business logic in `apps/api` |
| `docs/` (trimmed ARCHITECTURE.md) | Raw notes in `ai/sessions/` |
| `data-sample/` | Full datasets |
| | Deployment config, `.env` |

## 5. Data

- Keep it out of plain git: GitHub recommends repos stay under 1 GB, and single files over 100 MB are rejected
- Up to a few GB: private repo + Git LFS (free tier: 10 GiB storage + 10 GiB bandwidth per month)
- Bigger: Cloudflare R2 / AWS S3, with the repo storing only a download script and the data version number
- Version datasets as `data-vN/`; the public repo only gets `data-sample/`

## 6. AI session notes

- Raw notes go only in `ai/sessions/`, following the template: goal → key prompts → AI's plan → what I changed → result/pitfalls
- When a session changes the architecture, write an ADR and update ARCHITECTURE.md
- Scrub the best parts and publish them in a public `docs/ai-journey/` or `xxx-ai-notes`

## 7. Security basics

- Never switch a private repo to public directly. To go public, create a new repo and export to it, or clean the history with `git filter-repo`
- Turn on Secret scanning and Push protection (free on public repos; private repos need the paid GitHub Secret Protection)
- Set up `.gitignore` first: `.env`, `data/`, `*.db`, `target/`, `node_modules/`
- Pick a License for the public repo: MIT (permissive) / AGPL (commercial use allowed, but modified versions that are distributed or run as a network service must publish their source). Code people can read but not use is called source-available

---

Next 👉 [05 Tools](05-tools.md)
