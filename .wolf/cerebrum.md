---
description: learned preferences, project conventions, and Do-Not-Repeat rules
budget_tokens: 2000
---
# Cerebrum

> OpenWolf's learning memory. Updated automatically as the AI learns from interactions.
> Do not edit manually unless correcting an error.
> Last updated: 2026-10-12

## User Preferences

<!-- How the user likes things done. Code style, tools, patterns, communication. -->
- Prefers long planning/review before changes; priorities are low maintenance + keeping the current hyde-hyde/m10c look.
- Authors content in Markdown; likes Relearn-style notice boxes.

## Key Learnings

- **Project:** russfeld.me
- hyde-hyde is abandoned (upstream HEAD == pinned 25c8440); plan is a lean in-repo theme.
- Analytics: Google Analytics only (Plausible no longer used). Config GA ID is a dead UA id.
- Old sites: /workspaces/archive/ciswebsite_repo (PHP, includes only), Jekyll at russfeld.me_files_repo (+ rendered russfeld.me_repo).

## Do-Not-Repeat

<!-- Mistakes made and corrected. Each entry prevents the same mistake recurring. -->
<!-- Format: [YYYY-MM-DD] Description of what went wrong and what to do instead. -->
- [2026-10-10] Never change existing public URLs (blog, recipes, projects, about, talks): they are linked externally and indexed by Google. Use aliases/301s for anything moved; keep `:filename` frontmatter date/slug config.
- [2026-10-10] Before bulk-optimizing images, separate inline slide images from downloadable/print files (href targets, openhouse/files print templates). I resized 14000px print templates by mistake and had to restore them.
- [2026-10-12] Never `pkill -f <pattern>` where the pattern appears in your own command line: it kills the running command (exit 144). Kill by PID or exact process name.
- [2026-10-12] Before deleting layout files as "unreferenced", rely on a build (missing partials error at render time); grep-based reference checks missed nested calls (post-comment, posts-list).
- [2026-10-12] Some content files (and .gitignore) use CRLF line endings; run `file` before editing any existing file. Edit them byte-wise (or with sed) so endings are preserved; Python text-mode read/write silently converts to LF and rewrites the whole file in the diff.
- [2026-10-12] In .bib files write percent signs as `\%`: a bare `%` starts a LaTeX comment and the parser silently drops the rest of the value. Separate authors with ` and `, never commas (some ASEE exports use commas).

- [2026-12-08] Hugo templates: never pipe into `replace` (`x | replace "a" "b"` passes x as the NEW argument, silently producing empty strings); call `replace $s "a" "b"` explicitly. Partials can only `return` once, at the end (not inside if/range).
- [2026-12-08] Testing the minimal TeX install with /usr/bin on PATH is not clean: system mktextfm/mf silently fill in missing fonts. Set MKTEXTFM=0 MKTEXPK=0 (and check `pdffonts` for Type 3) to simulate the Docker image.
- [2026-12-08] Don't `git rm --cached` / stage anything while the user's staged commit is pending on the current branch; leave new work unstaged until they commit.
- [2026-12-11] Markdown-emitting shortcodes (`{{% %}}`): pipe text fields through `safeHTML`. Plain `{{ . }}` escapes `'` to `&#39;`, so Goldmark's typographer skips the smart quote ("department's" lost its &rsquo;).
- [2026-12-11] No poppler/pdftotext in the rebuilt devcontainer and no sudo: extract PDF text for CV diffs with pdfjs-dist (`npm i pdfjs-dist` in the scratchpad, small getTextContent script).
- [2026-12-11] Markdown hard breaks (two trailing spaces) get stripped when writing template files; emit them as a literal `{{ "  \n" }}` instead.

## Decision Log

<!-- Significant technical decisions with rationale. Why X was chosen over Y. -->
- [2026-10-10] Stay on Hugo (not Nuxt/Relearn) for low maintenance; full plan in ~/.claude/plans/hi-claude-review-the-hashed-stearns.md.
- [2026-10-10] CV: separate Overleaf .bib files -> `npm run bib` -> committed data/bib/*.json; YAML for grants/awards/teaching/service; PDF CV stays manual.
- [2026-10-12] Theme vendored into repo (no submodules); SCSS compiled once to plain CSS in assets/css (m10c palette as --color-* custom properties) so any Hugo edition builds it and resources/_gen is gone. Verified pixel-identical (28 screenshots).
- [2026-10-10] Legacy content -> archive.russfeld.me (pre-rendered PHP site, fresh pruned repo, frozen + banner, 301s from all old URLs).
- [2026-10-12] Recipes use flat `image`/`image_alt` front matter (chowdown layout dropped; ingredients stay as Markdown, so JSON-LD has no recipeIngredient). Blog/projects/talks keep `header.teaser`/`overlay_image`/`caption` (they differ per page); list partials take `image` first, then `header.teaser`.
- [2026-10-12] Phase 2 decisions: bib/*.bib in the repo is the master copy (synced to Overleaf). CV split via custom field `cvsection = {other}` (default peer reviewed); custom fields `acceptance`, `acceptanceurl`, `award`. Consistent APA-ish citations, own name bolded via `author+an` highlight. Unpublished papers show their `note`. Only grants move to YAML (awards/teaching/service stay Markdown). /research/ gets a sidebar menu item. Talks move deferred until talks.bib exists.
- [2026-10-12] Phase 2 built: `npm run bib` (scripts/bib2json.mjs, @retorquere/bibtex-parser 11.0.0, sentence-casing off) -> data/bib/*.json; partials cite.html/cite-names.html; shortcodes cv/bib (HTML) and cv/grants (Markdown, call with {{% %}} so tocbot gets heading ids); research subpages via `bibkey:`/`grant:` front matter + partials/research-entry.html hook in page-single/content.html.
- [2026-11-14] Awards moved to `data/awards.yaml` (`cv/awards` shortcode). About page (`content/about/_index.md`) pulls grants (`cv/grants summary="true"`, uses `agency`), awards (`summary: true` entries) and papers with bib field `selected = {true}`; education/work/teaching/curriculum there stay hand-synced yearly. Eval PDFs/tex live in gitignored `/evals`; private follow-ups in `evals/cv-followups.md`.
- [2026-11-16] CV sync: LaTeX CV stays manual in a separate Overleaf project (local working copy in gitignored evals/cv_latex/, backup cv.orig.tex). It now reads papers.bib (copy of bib/papers.bib) via a biber sourcemap: cvsection=other -> keyword cvother; acceptance/award -> addendum. Full CV, teaching-first (Courses tables, Curriculum & Program Development, Student Mentoring). No TEVAL numbers on either CV. PDF keeps a brief Computer Support Specialist entry and drops Personal Consulting (website keeps both).
- [2026-11-16] KRIATE funder is shown publicly as "Private Donor" only (never name the foundation). AI Education grant is $886,922, 2026 - 2029.
- [2026-12-07] PDF CV moves into the repo: Hugo generates `cvdata.tex` macros from YAML, a hand-written `cv/cv.tex` holds prose and section order, minimal TL2025 via a shared `cv/install-tex.sh` (devcontainer + Docker stage), PDF built in CI only (not committed) at /assets/files/cv.pdf, a LaTeX failure blocks deploy, "Last updated" = last git commit touching CV data. List-like CV sections (incl. talks/presentations, replacing the talks.bib idea) move to YAML with per-item `web`/`pdf` flags; unfunded proposals are shown on both. Overleaf retired. Plan: ~/.claude/plans/cv-pdf-in-repo.md.
- [2026-12-11] Phase 3 done: CV list sections live in `data/cv/*.yaml` (service, development, talks, courses, programs, education, mentoring) with one `{{% cv/<name> %}}` shortcode and one `\cv<Name>` macro each; only Summary and Professional Experience stay hand-written in both cv.md and cv.tex. Where web and PDF order differed, the PDF order won. Both outputs use the PDF's Teaching structure; every course gets a shared `description` (pending for CC/Cyber Pipeline courses); no teacher-effectiveness numbers anywhere; talk pages stay at /talks/. User does a full content review after the restructuring.
