# VERSIONING.md: Git version control rules

## 1. Version numbers (SemVer)
`MAJOR.MINOR.PATCH`, e.g. `v1.4.2`
- MAJOR: breaking changes (big changes to interfaces or data structures)
- MINOR: new features, backward compatible
- PATCH: bug fixes
- Before 1.0, use `v0.x.y`; for pre-releases, `v1.2.0-beta.1`

## 2. Branches
```
main        always runnable, protected: can't merge unless CI passes, no force push
feat/xxx    new feature (one feature = one branch = one AI session)
fix/xxx     bug fix
spike/xxx   experimental prototype, never merged
hotfix/xxx  urgent production fix, branched from the latest tag
release/x.y optional: stabilization branch before a major release
```
- Even solo, go through PRs; merge with Squash merge, so one feature = one commit on main.

## 3. Commit messages (Conventional Commits, enforced by commitlint)
```
feat: add login               → MINOR +1
fix: release connection on timeout → PATCH +1
feat!: restructure user data  → MAJOR +1 (or write BREAKING CHANGE in the body)
docs: / refactor: / test: / chore: / perf:  → no version bump
```
One commit does one thing.

## 4. Releasing
- Tools: release-please (GitHub Action) or git-cliff (local)
- Flow:
  1. feat branch → PR → CI all green → Squash merge into main
  2. release-please automatically updates the "release PR" (version number + CHANGELOG.md)
  3. Run a soak test before a major release
  4. Merge the release PR → automatically tags `vX.Y.Z` + creates a GitHub Release
  5. The tag triggers: deployment + export of the public repo according to public-manifest.txt
- Build artifacts are attached to the GitHub Release, never committed to the repo.

## 5. Keeping the public repo's version in sync
- The private main repo is the source of truth for version numbers; the public repo uses the same tag.
- The public repo's CHANGELOG keeps only entries for the open-source parts (filtered by the export script).
- In an Open Core model, public modules have their own version numbers, and the private repo pins them in its dependencies.

## 6. Versioning docs and data
- The header of ARCHITECTURE.md records "Architecture version vN (matches code vX.Y.Z)"; every change has a matching ADR.
- Database migrations are add-only, never edited; datasets are versioned as `data-vN/`.
- Lockfiles (`pnpm-lock.yaml` / `Cargo.lock`) must be committed.

## 7. Rolling back
- A feature is broken: `git revert <squash commit>`, then ship a patch release
- Production crashes: redeploy the previous stable tag
- The AI messed up your local copy: `git switch main` to get back to a clean state, delete the feat branch, and start over
