#!/usr/bin/env bash
# Build the PDF CV locally into static/assets/files/cv.pdf (gitignored) so `hugo server` serves it.
# CI builds it in the Dockerfile's `cv` stage instead. Needs TeX from cv/install-tex.sh on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT

# "Last updated" = last commit touching CV inputs (same command as the CI workflow)
HUGO_CV_UPDATED=$(git log -1 --format=%cs -- data/ bib/ cv/ content/about/cv.md)
export HUGO_CV_UPDATED

# Hugo renders the data-driven sections to about/cv/cvdata.tex
hugo --quiet -d "$out/site"
cp "$out/site/about/cv/cvdata.tex" "$out/"

(cd cv && TEXINPUTS="$out:" latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$out" cv.tex >"$out/build.log" 2>&1) || {
  grep -E '^!' -A5 "$out/cv.log" 2>/dev/null || tail -30 "$out/build.log"
  exit 1
}
mkdir -p static/assets/files
cp "$out/cv.pdf" static/assets/files/cv.pdf
echo "Built static/assets/files/cv.pdf (last updated $HUGO_CV_UPDATED)"
