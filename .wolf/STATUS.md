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

- **Merged:** PR #20 (Fall 2026 projects, SIGCSE DOI) and PR #21 (PDF CV built in CI, Phases 0–2 of `~/.claude/plans/cv-pdf-in-repo.md`).
- **Staged on master, not committed:** Emporia State "Computer Science Expert (Part-Time)" experience entry, 2017–2019, NSF 1742519. It's in both `content/about/cv.md` and `cv/cv.tex`. This is not a grant role.
- **Next: Phase 3** of the plan (list sections to YAML).
- **Devcontainer rebuild pending:** until then, `latexmk` is the old apt TeX. A scratch install works with `cv/install-tex.sh <dir>`.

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
