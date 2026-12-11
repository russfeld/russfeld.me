# PDF CV

`cv.tex` is the source of the PDF served at `/assets/files/cv.pdf`. The PDF is built on every deploy and is not committed.

## How it is built

1. Hugo renders `content/about/cv.md` a second time, as `about/cv/cvdata.tex` (template `layouts/about/single.cvdata.tex`). That file defines one LaTeX macro per data-driven section:

   | Macro | Source |
   |---|---|
   | `\cvAwards` | `data/awards.yaml` |
   | `\cvGrants`, `\cvInternalGrants`, `\cvProposals` | `data/grants.yaml` (by `type` / `status`) |
   | `\cvEducation` | `data/cv/education.yaml` (degree fields, `advisors`, `honors`, `works`, `summary`) |
   | `\cvCourses` | `data/cv/courses.yaml` (groups of courses, one table each; a shared `description` goes in a row under its course via `\cvdesc`) |
   | `\cvPrograms` | `data/cv/programs.yaml` (Curriculum & Program Development entries) |
   | `\cvMentoring` | `data/cv/mentoring.yaml` (shared bullets; counts are by hand, check them against `content/about/projects.md`) |
   | `\cvService` | `data/cv/service.yaml` (subsections with entries; PDF bullets only from `pdf.items`) |
   | `\cvDevelopment` | `data/cv/development.yaml` (`memberships`, `workshops`; `url` links the title on the web only) |
   | `\cvInvitedTalks`, `\cvPresentations` | `data/cv/talks.yaml` (`invited`, `presentations`; web `video`/`slides` links; PDF line from `pdf.venue` or `pdf.line`) |
   | `\cvUpdated` | env `HUGO_CV_UPDATED`: date of the last commit touching `data/`, `bib/`, `cv/` or `content/about/cv.md` |

2. `cv.tex` does `\input{cvdata}`, calls those macros wherever it wants them (so the PDF's section order is set here), and reads publications straight from `../bib/papers.bib` with biblatex.
3. `latexmk` builds the PDF. Any LaTeX error fails the build, so a broken CV blocks the deploy (the Dockerfile `cv` stage; pull requests run the same build as a check).

Prose sections (summary, professional experience) are still hand-written here, and separately in `content/about/cv.md`.

## Editing data

- Website and PDF share the YAML entries. Item order = file order.
- `web: false` or `pdf: false` hides an item in that output.
- `pdf:` can instead be a map of fields that replace the regular ones in the PDF only, e.g.

  ```yaml
  - title: Kansas 4-H Distinguished Service Award Recipient
    years: "2013"
    pdf:
      title: Kansas 4-H Distinguished Service Award
  ```

- Text fields may use simple Markdown: `[text](url)`, `**bold**`, `_italic_`. LaTeX special characters are escaped automatically (`layouts/partials/cv/tex.html`).
- Grant proposals that revise an earlier one get `follows: <slug>`; both outputs then show "Revised from" / "Revised as".

## Building locally

The devcontainer installs the TeX it needs (`cv/install-tex.sh`, a minimal TeX Live 2025, about 175 MB). Then:

```bash
scripts/build-cv.sh    # -> static/assets/files/cv.pdf (gitignored), served by `hugo server`
```

If LaTeX reports a missing `.sty` file, add its package to `PACKAGES` in `cv/install-tex.sh` (`tlmgr search --global --file /name.sty` finds it) and rebuild the devcontainer.

## Font note

The minimal TeX install has no bitmap-font tooling, so every glyph must come from a Type 1 font. Text-mode `\$` normally uses the TS1 font, which isn't installed, so `cv.tex` maps it back to the regular Computer Modern `$`. If a new symbol fails with "Font TS1/... not loadable", that's the cause: use an OT1 alternative or add the font's package.
