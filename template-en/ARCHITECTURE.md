# ARCHITECTURE.md

> The project's technical blueprint and development rules. The AI must read this file before planning, writing code, or refactoring.
> Architecture version: v1 (matches code v0.1.0) · Last updated: YYYY-MM-DD
> Keep this file under 200 lines; put details in `docs/arch/`. Versioning and release rules are in `docs/VERSIONING.md`.

## 0. Rule levels (read first)
- **Hard red lines**: cannot be bypassed; can only be changed through an ADR (`ai/decisions/`); enforced by CI.
- **Soft defaults**: recommended practice. If there's a better approach, **propose it first** — don't silently follow it, and don't silently change it.

### Hard red lines
1. Don't bring in frameworks/libraries outside the tech stack (section 2); any new dependency must be explained in the spec and confirmed
2. Follow the module dependency direction (section 3); no circular dependencies; the web layer never talks to the database directly
3. Secrets are read only from environment variables; no real secrets or user data in code, logs, or commits
4. Never change or delete tests just to make them pass
5. Don't change files outside the spec (`docs/specs/`); if one change touches more than [N] files, split the task first
6. Timers, connections, and file handles must be released; caches must have a size limit; external requests must have a timeout and a retry limit
7. Don't duplicate existing utility functions; search `packages/shared` first
8. Never push directly to main, never force push

## 1. Project overview
- One-line pitch: [xxx is a ... tool/app]
- Target users: [who uses it]
- MVP core features: 1. [Feature A]  2. [Feature B]
- Explicitly out of scope: [...]

## 2. Tech stack (hard red line; changes require an ADR)
| Layer | Choice | Version | Notes |
|---|---|---|---|
| Frontend | [Next.js / Vue] | [x.y] | |
| Backend | [Rust Axum / Node] | [x.y] | |
| Database | [PostgreSQL / SQLite] | | Migration tool: [sqlx / prisma] |
| Storage | [Cloudflare R2] | | Large files, datasets |
| Deployment | [Vercel / VPS + Docker] | | |
| Package manager | [pnpm / cargo] | | Never mix |

## 3. System structure
```
[Client] → [Backend API] → [Database]
              ↘ [Object storage]
              ↘ [Third-party services]
```
### Module registry
| Module | Responsibility | Public interface | Allowed dependencies |
|---|---|---|---|
| `apps/web` | Pages and interaction | Routed pages | packages/shared, API client |
| `apps/api` | Business orchestration, auth | HTTP API (schema in docs/arch/api.md) | packages/core, packages/shared |
| `packages/core` | Pure business logic, no IO, can be open-sourced | Functions/types | packages/shared |
| `packages/shared` | Types, constants, utilities | Types/utility functions | None |

Every new feature must belong to an existing module; if a new module is needed, request it in the proposal.

### Extension points
- New endpoint: `apps/api/routes/<feature>/`
- New business logic: `packages/core/features/<feature>/`
- New page: `apps/web/app/<feature>/`

## 4. Directory conventions
```
ARCHITECTURE.md  AGENTS.md  CLAUDE.md  CHANGELOG.md
apps/            runnable apps
packages/        reusable modules (open-source candidates)
features/_example/  golden path example (Golden Path)
docs/arch/       architecture details   docs/specs/  feature specs   docs/VERSIONING.md
ai/prompts/  ai/sessions/  ai/decisions/
data-sample/     sample data (full data lives in object storage)
scripts/         build, export, data download
public-manifest.txt  .env.example
```

## 5. Data model (core entities)
| Entity | Key fields | Notes |
|---|---|---|
| User | id, email, created_at | |
| [Item] | id, owner_id, ... | |
- Migration files are add-only, never edited; never hand-edit the production database.
- Datasets are versioned as `data-vN/`; currently using: [data-v1]

## 6. Development rules (soft defaults)
- Style: [TypeScript strict / Rust clippy with no warnings]; files kebab-case, types PascalCase, variables camelCase
- Keep each file to ≤ [300] lines if possible; each function does one thing
- Use one consistent error handling and log format, following `features/_example/`
- New core logic comes with unit tests; core flows have smoke tests
- Before committing: `[pnpm check]` or `[cargo clippy -- -D warnings && cargo test]`

### About the golden path example (features/_example/)
- Must copy: directory structure, public interface shape, error handling, logging, test location
- No need to copy: internal algorithms, how data is processed, UI details

## 7. AI workflow
**Proposal mode** (think only, no code)
1. Read this file, the related modules, and `_example`
2. Describe how you'd do it with A Keep the existing architecture / B Blend the existing architecture with new ideas / C Redesign from scratch
3. For each option, write: advantages, costs, whether it touches a red line, impact on existing code; point out where existing patterns don't fit
4. Wait for me to choose

**Build mode** (new session)
1. Following the chosen option, write `docs/specs/YYYY-MM-DD-feature-name.md` and wait for my confirmation
2. Implement in small steps on a `feat/xxx` branch, each step runnable
3. Run all checks until they pass
4. Write `ai/sessions/YYYY-MM-DD-topic.md`: goal, changes, pitfalls
5. If the architecture changed: write an ADR → update this file (architecture version +1) → sync `_example`, scaffolding, and CI rules

**Experiments**: try bold ideas as prototypes in `spike/xxx`, where soft defaults can be skipped for now; a spike is never merged — once the idea is proven, rewrite it properly following the rules. On a team, a spike starts with an Issue (questions, pass criteria, time limit), begins once the owner approves, and its conclusion goes back into the Issue.

## 8. Machine-enforced checklist (CI must pass)
- Module boundaries: [dependency-cruiser / eslint-plugin-boundaries / cargo workspace]
- Dependency audit: [dependency allowlist script / cargo-deny]
- Dead code and unused dependencies: [knip / cargo-machete]
- Types and style: [tsc strict + eslint / clippy + rustfmt]
- Complexity and file length: [eslint max-lines, complexity / clippy]
- API contract tests: [zod / OpenAPI / serde]
- Smoke tests: [Playwright / integration tests]
- Commit format: commitlint (see VERSIONING.md)
- Before a major release: soak test for 30–60 minutes (memory, error rate)

## 9. Repo matrix and open-source boundary
- Repos (in one GitHub Organization): `xxx-core` private main repo, single source of truth · [`xxx` public repo / `xxx-data` / `xxx-ai-notes` / `<org>.github.io`: needed / later]
- Flow: private → public, one-way export; no development in the public repo
- Can be public: `packages/core`, `packages/shared`, `docs/`, `data-sample/`
- Private only: business logic in `apps/api`, raw `ai/sessions/` logs, full data, deployment config
- Export list: `public-manifest.txt` (the public repo gets a trimmed ARCHITECTURE.md: only the open modules' architecture and contribution rules, without business logic, deployment details, or private modules)

## 10. Roadmap
- [ ] v0.1 MVP: [Features A, B]
- [ ] v0.2: [...]
- [ ] v1.0: [...]

## 11. Tech debt and pending migrations
- [Problem / old code to migrate to the new pattern] — planned for [version]

## 12. Periodic review (every 3–5 features)
- Review the repo against this file: drift, duplicate code, dead code — clean up only, no new features
- Review the rules themselves: which constraints are outdated or slowing development
