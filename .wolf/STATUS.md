---
description: session handoff, regenerate with /handoff when a quest finishes
budget_tokens: 1000
---
# STATUS — russfeld.me

> Single source of truth for resuming work. Read this FIRST when starting a session.
> Last updated: 2026-12-11

Approved plan (read for phase details): `~/.claude/plans/hi-claude-review-the-hashed-stearns.md`
Phases: 0 URL baseline ✅ · 1 lean theme ✅ · 2 data-driven CV + Research ✅ (talks pending) · 3 recipe cleanup ✅ · 4 archive ✅

## ✅ Done (all merged to `master`; HEAD `653a57c`, PR #19)

- **Live:** russfeld.me and archive.russfeld.me serve the new sites.
- **Phases 0–4** of the redesign plan (PRs #13–17): see `~/.claude/plans/hi-claude-review-the-hashed-stearns.md`.
- **PR #18:** student projects for 2024–2026. **PR #19:** CV typo fixes, Student Mentoring, grouped service, AI Education grant.

## 🔧 In progress (2026-12-11)

- **Phase 3** of `~/.claude/plans/cv-pdf-in-repo.md` (list sections to YAML in `data/cv/`):
  - ✅ Service (PR #22), ✅ Professional Development + Talks (PR #23), ✅ Courses + Curriculum & Program Development (branch `cv-courses`, stacked on #23)
  - Courses decisions (user, 2026-12-11): both outputs use the PDF split (course tables, then Curriculum & Program Development, then Student Mentoring); every course gets a shared `description` (PDF: full-width row via `\cvdesc`); program text lives in `data/cv/programs.yaml`; no teacher-effectiveness numbers anywhere
  - Next: write `description`s for the CC 410/520/110/310/210, CC 710/711/730/750 and HS courses (user to review); then 5. Education, 6. Student Mentoring
- **Pattern per section:** a YAML file, a Markdown-emitting shortcode (`{{% %}}`), a macro in `layouts/about/single.cvdata.tex`, called from `cv/cv.tex`. Verify: PDF text diff empty (pdfjs script, see cerebrum), CV HTML diff only intended, About page unchanged, `check-urls.sh` passes. Where web and PDF order differed, the PDF order was used.
- **Talk pages stay at `/talks/`** (user, 2026-12-11: most are not research).
- Emporia State entry was committed in `654b332`; the devcontainer rebuild is done (TL2025 at `/usr/local/texlive`).

## Later

- **Projects page:** names for older CIS 642/643 teams (the user is still collecting them).
- **SIGCSE 2027 paper:** after mid-February 2027, replace the entry with the final ACM citation (reminder in `evals/cv-followups.md`).
- **Other:**
  - draft subpages `content/research/papers/building-the-cyber-pipeline/` and `content/research/grants/kriate/` need filling or deleting
  - the archive is missing two videos
  - the 301s on the live domain still need a curl check
- **Resolved:** the CDER 2014 chapter was never published, so it stays off the CV.

## Context

- **Workflow:** work on a branch. Since 2026-12-11 `gh` is installed and Claude may commit (GPG signing works) and open PRs; the user merges.
- **Private data:** `/evals` (eval PDFs/tex, follow-ups) is gitignored and never goes in the repo; don't publish student comments.
- **Quirks:**
  - `cv.md` and `_index.md` use CRLF line endings: edit with Python `newline=''`
  - Overleaf is retired. `evals/cv_latex/` is the last local copy of the LaTeX CV until the plan moves it into `cv/`
  - The TeX in the current container was apt-installed by hand (not in the devcontainer), so it's gone after a rebuild
  - in .bib, escape `%` as `\%` and separate authors with ` and `
- **Tools:** non-extended Hugo, Node 24, `gh` (authed), no poppler.

```bash
npm run bib                                                   # bib/*.bib -> data/bib/*.json (commit the JSON)
hugo --minify -d /tmp/out && scripts/check-urls.sh /tmp/out   # zero missing baseline URLs required
```
