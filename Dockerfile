FROM hugomods/hugo:ci-0.148.1 as build

# "Last updated" date for the PDF CV (git date of the last CV data change; see the workflow)
ARG HUGO_CV_UPDATED
COPY ./ /site
WORKDIR /site
RUN hugo --minify

# Minimal TeX Live (cached layer; only rebuilds when cv/install-tex.sh changes)
FROM debian:trixie-slim AS tex
RUN apt-get update \
    && apt-get install -y --no-install-recommends perl curl ca-certificates xz-utils \
    && rm -rf /var/lib/apt/lists/*
COPY cv/install-tex.sh /tmp/install-tex.sh
RUN /tmp/install-tex.sh /usr/local/texlive
ENV PATH=/usr/local/texlive/bin/current:$PATH

# PDF CV; any LaTeX error fails the build (and so blocks the deploy)
FROM tex AS cv
COPY cv/ /src/cv/
COPY bib/ /src/bib/
COPY --from=build /site/public/about/cv/cvdata.tex /src/cv/
WORKDIR /src/cv
RUN latexmk -pdf -interaction=nonstopmode -halt-on-error cv.tex

#Copy static files to Nginx
FROM nginx:alpine
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY --from=build /site/public /usr/share/nginx/html
COPY --from=cv /src/cv/cv.pdf /usr/share/nginx/html/assets/files/cv.pdf
RUN rm /usr/share/nginx/html/about/cv/cvdata.tex

WORKDIR /usr/share/nginx/html
