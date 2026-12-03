FROM debian:trixie-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl perl xz-utils bzip2 \
      build-essential \
      fonts-freefont-otf \
      fontconfig \
 && rm -rf /var/lib/apt/lists/*

ARG TEXLIVE_REPOSITORY=https://mirror.ctan.org/systems/texlive/tlnet
ENV PATH=/opt/texlive/bin:/usr/local/bin:/usr/bin:/bin
RUN mkdir /tmp/texlive-install \
 && curl -fsSL "${TEXLIVE_REPOSITORY}/install-tl-unx.tar.gz" -o /tmp/install-tl.tar.gz \
 && tar -xzf /tmp/install-tl.tar.gz -C /tmp/texlive-install --strip-components=1 \
 && /tmp/texlive-install/install-tl --no-interaction --scheme=basic \
      --no-doc-install --no-src-install --texdir=/opt/texlive/2026 \
      --repository="${TEXLIVE_REPOSITORY}" \
 && ln -s /opt/texlive/2026/bin/* /opt/texlive/bin \
 && tlmgr --version | grep 'version 2026' \
 && tlmgr install collection-luatex collection-latexextra collection-langeuropean \
 && rm -rf /tmp/texlive-install /tmp/install-tl.tar.gz

RUN tlmgr install metapost

ARG GREGORIO_VERSION=6.2.0
ARG GREGORIO_SHA256=f324c191183fcde61963a50d0ebafdb3640a691b7a44325af0a9990ba92fd6d7
RUN curl -fsSL "https://github.com/gregorio-project/gregorio/releases/download/v${GREGORIO_VERSION}/gregorio-${GREGORIO_VERSION}.tar.bz2" -o /tmp/gregorio.tar.bz2 \
 && echo "${GREGORIO_SHA256}  /tmp/gregorio.tar.bz2" | sha256sum -c - \
 && mkdir /tmp/gregorio \
 && tar -xjf /tmp/gregorio.tar.bz2 -C /tmp/gregorio --strip-components=1 \
 && cd /tmp/gregorio \
 && ./configure \
 && make -j2 \
 && make install \
 && SKIP=docs,examples,font-sources ./install-gtex.sh system \
 && rm -rf /tmp/gregorio /tmp/gregorio.tar.bz2

ENV TEXMFVAR=/tmp/texmf-var
WORKDIR /work
COPY --chmod=755 build-pdf.sh /usr/local/bin/build-pdf
ENTRYPOINT ["build-pdf"]
