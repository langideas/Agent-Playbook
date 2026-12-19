# 02 Step-by-Step Guide: From Zero to Your First Feature

![Seven steps to get started](../../images/06-quick-start.png)

> For: people with no coding background who build projects with AI agents like Claude Code / Cursor / Codex.
> For a personal project, steps 1–4 are enough to start building normally. Do steps 5–7 later, when you want to open-source or your data gets big.
> You can ask the AI to run every command below for you. You just need to understand what each step does.

---

## Step 0: Get ready

- A GitHub account
- `git` installed on your computer (type `git --version` in the terminal; if you see a version number, you're set)
- An AI coding tool (how to set it up: [05 Tools](05-tools.md))

---

## Step 1: Create an Organization and a private main repo

> If you start with the "send this to your AI agent" message in the README, the agent first settles the architecture in a local folder (step 2), then does this step and pushes the files. Either order works.

**Why**: The free Organization plan lets you create unlimited private repos. Later your public repo, data repo, and website can all live under the same Org, so the whole matrix is easy to see at a glance.

1. Click your avatar in the top right of GitHub → **Your organizations** → **New organization** → choose **Free**
   - Naming: one Org per product, named after the brand; every repo starts with the product name (`xxx-core`, `xxx`, `xxx-data`...). Check the names aren't taken on GitHub first
   - If an AI agent works on GitHub for you, give its GitHub tool access to the new Org once it exists, or it can't push
2. In the Org, create a new repo called `xxx-core` and set visibility to **Private** (replace `xxx` with your project name)
3. Clone it to your computer, then copy **every file in this guide's `template-en/` folder (including hidden files that start with `.`)** into it:

```bash
git clone https://github.com/<your-org>/xxx-core.git
cd xxx-core
cp -r /path/to/Agent-Playbook/template-en/. .
git add . && git commit -m "chore: init from Agent-Playbook" && git push
```

4. **Turn on the safety switches**: repo → Settings → security settings (labelled Advanced Security or Code security) → turn on **Secret scanning** and **Push protection** (if the AI accidentally writes a secret key into the code, GitHub will block the push). ⚠️ Secret scanning on private repos is a paid feature (GitHub Secret Protection); on the free plan, make sure `.gitignore` covers `.env`. It's free on public repos
5. **Protect the main branch**: Settings → Branches (or Rules → Rulesets) → add rules for `main`:
   - Require a pull request before merging (every change has to go through a PR)
   - Require status checks to pass (no merging unless CI passes; tick the specific checks after you set up CI in step 3)
   - Block force pushes
   - ⚠️ **Note**: branch protection on private repositories is a paid GitHub feature (Pro / Team and up). In a free organization these rules won't apply to a private repo (they do work on public repos). Two options:
     - Upgrade the org to **GitHub Team** so the rules are enforced (recommended once you work with a team)
     - Stay on the free plan and follow the rules by habit: always use a PR, never push to main directly, as `AGENTS.md` and hard red line #8 already say. CI still runs on every PR; it just can't block the merge, so check it's green before you merge
6. Check that `.gitignore` includes: `.env`, `data/`, `*.db`, `node_modules/`, `target/`

> 💡 Solo: create only `xxx-core` for now, and the other repos in steps 5–7 when you need them. With a team: create the whole matrix now, each repo with a README saying what goes there and who can push, so members know where to push.

✅ Done when: you can see `ARCHITECTURE.md`, `AGENTS.md`, `docs/`, `ai/`, and the other files in your private repo.

---

## Step 2: Decide the architecture with the AI and fill in the three core documents

This is the most important step of the whole method. **Talk first, no code.**

1. Open your AI tool and start a new session
2. Send it the contents of [`ai/prompts/00-init-architecture.md`](../../../template-en/ai/prompts/00-init-architecture.md), and write your project idea in plain words after it (you can write prompts in your own language)
3. The AI will ask you questions first, then offer 2–3 technical options. Pick one, and ask it to explain anything you don't understand in plain words
4. Once decided, have it fill in `ARCHITECTURE.md`. **Fill in at least these four parts**:
   - Section 0 Hard red lines (you can keep the template's 8 rules as they are; change `[N]` to a real number, like 10)
   - Section 1 Project overview (one-line pitch, target users, MVP features, what you're clearly not doing)
   - Section 2 Tech stack (what you use for each layer, with version numbers)
   - Section 3 Module registry (what each module is responsible for and what it's allowed to depend on)
5. Have it replace `[pnpm check]` in `AGENTS.md` with your project's real check command
6. `docs/VERSIONING.md` usually doesn't need changes; just read it through once
7. Commit:

```bash
git add . && git commit -m "docs: define architecture v1" && git push
```

> 💡 Everything in `[square brackets]` in these files is a placeholder to fill in. When you're done, ask the AI: "List every [ ] placeholder that hasn't been filled in yet."
> 💡 Keep `ARCHITECTURE.md` under 200 lines. If it's too long, the AI actually takes in less of it. Put details in `docs/arch/`.

✅ Done when: there are no `[ ]` placeholders left in `ARCHITECTURE.md` (except the roadmap checkboxes).

---

## Step 3: Have the AI build a template feature (Golden Path) and CI first

**Why**: The AI is best at "doing it like the example". Give it one standard template first, and every later feature will follow the same structure instead of each one being built a different way.

1. Start a new session and send:

```
Read ARCHITECTURE.md and AGENTS.md first.
Build a minimal example feature in features/_example/ (for example, a "say hello" endpoint + one page).
It must cover: folder structure, the shape of its public interface, error handling, logging, and unit tests.
Do not build any real product features. When done, update features/_example/README.md to explain what each file does.
```

2. Then have it set up CI (`.github/workflows/ci.yml` already has a skeleton):

```
Following the "machine-enforced checklist" in section 8 of ARCHITECTURE.md, replace the TODOs in .github/workflows/ci.yml with this project's real check commands.
Include at least: type checking, lint, module boundary checks, unit tests, and commitlint.
It must also be possible to run all checks locally with one command; write that command into AGENTS.md.
```

3. After pushing, go to the repo's **Actions** page and check that CI is all green. Once it is, go back to step 1, item 5, and mark these checks as Required

✅ Done when: `features/_example/` runs and CI is all green.

---

## Step 4: Take every feature through the full process

![Propose first, then build](../../images/03-propose-then-build.png)

### 4.1 Proposal mode (think only, no code)

In a new session, send [`ai/prompts/01-propose.md`](../../../template-en/ai/prompts/01-propose.md), replacing `<feature description>` with the feature you want.

The AI will give you three options:

| Option | What it means | When to pick it |
|---|---|---|
| A Keep | Build it fully within the current architecture | Ordinary features where the current structure is enough |
| B Blend | Current architecture + a new idea | The most common pick: keep the foundation, take in the good ideas |
| C Redesign | How it would be done starting from scratch | Useful for spotting problems in the current architecture; actually adopting it requires an ADR |

Each option has to cover: benefits, costs, whether it touches a red line, and its impact on existing code. **You choose**, and you confirm it doesn't cross a red line.

### 4.2 Build mode (start a new session)

> One feature = one new session = one branch. Long sessions "forget the rules".

1. In a new session, send [`ai/prompts/02-build.md`](../../../template-en/ai/prompts/02-build.md) and tell it which option you picked
2. The AI first writes `docs/specs/YYYY-MM-DD-feature-name.md`. **It only writes code after you approve it**
3. The AI creates a branch `feat/feature-name` and builds in small steps, each one working
4. Run all the checks; they must all be green
5. The AI writes a session note `ai/sessions/YYYY-MM-DD-topic.md` (goal, changes, pitfalls it hit)
6. Open a PR → CI all green → **Squash merge** into main (one feature = one commit on main)

```bash
# The AI usually runs these itself; you just need to understand them
git switch -c feat/login
# ...development...
git push -u origin feat/login
# Then on GitHub click "Compare & pull request", and choose "Squash and merge" when merging
```

### 4.3 If the architecture needs to change

Only needed when option C is adopted, or when option B changes a red line or the module structure:

1. Copy `ai/decisions/_TEMPLATE.md` and write an ADR (why it's changing, what it's changing to, which options were rejected)
2. Update `ARCHITECTURE.md` and bump the "architecture version" at the top by 1
3. Update `features/_example/`, the scaffolding, and the CI rules to match, so the new pattern becomes the new template
4. You don't have to rewrite old code right away. Note it in `ARCHITECTURE.md` section 11, "Tech debt and pending migrations"

✅ Done when: the feature is merged into main, and `docs/specs/` and `ai/sessions/` each have one new file.

---

## Step 5: Choose your open-source modules and set up one-way export (only when you want to open-source)

![Repo matrix](../../images/04-repo-matrix.png)

1. Create a new **public** repo `xxx` in your Org
2. Edit `public-manifest.txt`, one path per line that's allowed to be public (it's a whitelist; anything not listed won't be exported)
3. Do a test run of the export script locally and check that the output folder has nothing private in it:

```bash
bash scripts/export-public.sh ../xxx-public-preview
```

4. If everything looks good, push it to the public repo and tag it with the same tag as the private repo:

```bash
cd ../xxx-public-preview
git init && git add . && git commit -m "release: v0.1.0"
git remote add origin https://github.com/<your-org>/xxx.git
git push -u origin main && git tag v0.1.0 && git push --tags
```

5. Pick a License for the public repo: MIT (permissive, anyone can use it) or AGPL (commercial use is allowed, but anyone who distributes a modified version or runs it as a network service must publish their modified source). If you only want people to read the code but not copy it, that's called source-available. Don't call it open source
6. Review outside PRs in the public repo, then **merge them back into the private main repo by hand** and export again. Don't develop directly in the public repo

> ⚠️ Never switch your private repo to public directly: old commits may contain secret keys and private code. To go public, create a new repo and export to it, or clean the history with `git filter-repo` first.

---

## Step 6: Move data to LFS or object storage (only when your data gets big)

GitHub recommends keeping a repo under 1 GB, and any single file over 100 MB will be rejected when you push.

| Data size | Where it goes | How |
|---|---|---|
| Samples of a few dozen MB | The repo's `data-sample/` | Commit directly; include it in the public repo too |
| Up to a few GB | Private repo + Git LFS | Free tier: 10 GiB storage + 10 GiB download bandwidth per month (counted per account/Org) |
| Bigger | Cloudflare R2 / S3 | The repo only stores a download script and the data version number |

```bash
# Git LFS example
git lfs install
git lfs track "data/**"
git add .gitattributes && git commit -m "chore: track data with lfs"
```

Version your datasets as `data-v1/`, `data-v2/`, and note which version is current in `ARCHITECTURE.md` section 5.

---

## Step 7 (optional): Website and a repo for sharing what you learned

- `<org-name>.github.io`: use GitHub Pages for a website or docs site (the repo must be named exactly this; you can also turn on Pages in any repo)
- `xxx-ai-notes`: take the best parts of `ai/sessions/`, **scrub them** (remove secret keys, personal info, business details), and publish them to share what you've learned working with AI

---

## Regular reviews: a clean-up pass every 3–5 features

In a new session, send [`ai/prompts/03-review.md`](../../../template-en/ai/prompts/03-review.md). This round is **tidy-up only, no new features**:

- Compare the code against `ARCHITECTURE.md` to find drift, duplicate code, and dead code
- Review the rules themselves: which constraints are outdated and getting in the way → loosen what should be loosened, and write an ADR for what should be upgraded

---

Next 👉 [03 Daily workflow](03-daily-workflow.md)
