FROM mcr.microsoft.com/devcontainers/javascript-node:24-trixie
# [Optional] Uncomment this section to install additional OS packages.
# RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
#     && apt-get -y install --no-install-recommends zsh

# [Optional] Uncomment if you want to install an additional version of node using nvm
# ARG EXTRA_NODE_VERSION=10
# RUN su node -c "source /usr/local/share/nvm/nvm.sh && nvm install ${EXTRA_NODE_VERSION}"

# [Optional] Uncomment if you want to install more global node modules
RUN su node -c "npm install -g npm-check-updates openwolf"

# Minimal TeX Live for the PDF CV (same script as the site Dockerfile)
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends perl curl ca-certificates xz-utils \
    && rm -rf /var/lib/apt/lists/*
COPY cv/install-tex.sh /tmp/install-tex.sh
RUN /tmp/install-tex.sh /usr/local/texlive && rm /tmp/install-tex.sh
ENV PATH=/usr/local/texlive/bin/current:$PATH
