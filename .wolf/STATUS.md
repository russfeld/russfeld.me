---
description: session handoff, regenerate with /handoff when a quest finishes
budget_tokens: 1000
---
# STATUS — russfeld.me

> Single source of truth for resuming work. Read this FIRST when starting a session.
> Last updated: 2026-12-08

Approved plan (read for phase details): `~/.claude/plans/hi-claude-review-the-hashed-stearns.md`
Phases: 0 URL baseline ✅ · 1 lean theme ✅ · 2 data-driven CV + Research ✅ (talks pending) · 3 recipe cleanup ✅ · 4 archive ✅

## ✅ Done (all merged to `master`; HEAD `653a57c`, PR #19)

- **Live:** russfeld.me and archive.russfeld.me serve the new sites.
- **Phases 0–4** of the redesign plan (PRs #13–17): see `~/.claude/plans/hi-claude-review-the-hashed-stearns.md`.
- **PR #18:** student projects for 2024–2026. **PR #19:** CV typo fixes, Student Mentoring, grouped service, AI Education grant.

## 🔧 In progress (2026-12-08)

- **Branch `fall2026-projects`** (staged, not committed): Fall 2026 projects, 642/643 names, SIGCSE 2027 DOI. The user commits this first.
- **PDF CV build, Phases 0–2 done, unstaged in the same working tree.** After the user commits the above, `git switch -c cv-pdf` carries it over.
  - Files: `cv/` (cv.tex, install-tex.sh, README.md), `scripts/build-cv.sh`, Dockerfile, workflow, `.devcontainer/*`, `.gitignore`, `config.toml`, `layouts/about/single.cvdata.tex`, `layouts/partials/cv/*`, `layouts/shortcodes/cv/grants.html`, `data/grants.yaml`, `data/awards.yaml`, `content/about/cv.md`.
  - Removing the committed `static/assets/files/cv.pdf` (`git rm --cached`) is still to do on the new branch.
  - Unverified: the Docker build (the PR check runs it) and a devcontainer rebuild.
- **Plan:** `~/.claude/plans/cv-pdf-in-repo.md`. Next is Phase 3 (list sections to YAML: service, professional development, presentations and talks, courses, education).
- The grants worksheet (`evals/grants-worksheet.md`) is complete and entered into `data/grants.yaml`.

## Later

- **Projects page:** names for older CIS 642/643 teams (the user is still collecting them).
- **SIGCSE 2027 paper:** after mid-February 2027, replace the entry with the final ACM citation (reminder in `evals/cv-followups.md`).
- **Other:**
  - draft subpages `content/research/papers/building-the-cyber-pipeline/` and `content/research/grants/kriate/` need filling or deleting
  - the archive is missing two videos
  - the 301s on the live domain still need a curl check
- **Resolved:** the CDER 2014 chapter was never published, so it stays off the CV.

## Context

- **Workflow:** the user commits with GPG and opens/merges PRs. Work on a branch, stage changes, suggest a commit message; never commit for the user.
- **Private data:** `/evals` (eval PDFs/tex, follow-ups) is gitignored and never goes in the repo; don't publish student comments.
- **Quirks:**
  - `cv.md` and `_index.md` use CRLF line endings: edit with Python `newline=''`
  - Overleaf is retired. `evals/cv_latex/` is the last local copy of the LaTeX CV until the plan moves it into `cv/`
  - The TeX in the current container was apt-installed by hand (not in the devcontainer), so it's gone after a rebuild
  - in .bib, escape `%` as `\%` and separate authors with ` and `
- **Tools:** non-extended Hugo, Node 24, no `gh`.

```bash
npm run bib                                                   # bib/*.bib -> data/bib/*.json (commit the JSON)
hugo --minify -d /tmp/out && scripts/check-urls.sh /tmp/out   # zero missing baseline URLs required
```
