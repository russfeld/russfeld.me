#!/bin/sh
# Minimal TeX Live for building cv/cv.tex. Shared by .devcontainer/Dockerfile and the site Dockerfile.
# Pinned to the frozen TeX Live 2025 repository so builds are reproducible.
#
# Usage: cv/install-tex.sh [prefix]     (default /usr/local/texlive)
# Needs: perl, curl, tar, xz (Debian: perl curl ca-certificates xz-utils)
# Afterwards put "$prefix/bin/<arch>" on PATH; a "$prefix/bin/current" symlink is created for that.
set -eu

PREFIX="${1:-/usr/local/texlive}"
REPO="${TEXLIVE_REPO:-https://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2025/tlnet-final}"

# Packages the CV needs beyond scheme-infraonly. Keep sorted; add here when latexmk reports a missing .sty.
PACKAGES="
amsfonts biber biblatex enumitem etoolbox fontawesome5 geometry hyperref kvoptions l3packages
latex-bin latexmk logreq ltablex parskip titlesec tools url xcolor xltabular
"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "$REPO/install-tl-unx.tar.gz" | tar -xz -C "$tmp" --strip-components=1
cat > "$tmp/profile" <<EOF
selected_scheme scheme-infraonly
TEXDIR $PREFIX
TEXMFLOCAL $PREFIX/texmf-local
TEXMFSYSVAR $PREFIX/texmf-var
TEXMFSYSCONFIG $PREFIX/texmf-config
tlpdbopt_install_docfiles 0
tlpdbopt_install_srcfiles 0
tlpdbopt_autobackup 0
EOF
perl "$tmp/install-tl" --profile "$tmp/profile" --repository "$REPO" --no-interaction >/dev/null

arch="$(ls "$PREFIX/bin")"
ln -sfn "$PREFIX/bin/$arch" "$PREFIX/bin/current"
# shellcheck disable=SC2086
"$PREFIX/bin/current/tlmgr" install $PACKAGES >/dev/null
echo "TeX Live installed in $PREFIX ($(du -sh "$PREFIX" | cut -f1)); add $PREFIX/bin/current to PATH"
