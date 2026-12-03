FROM debian:trixie-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      texlive-luatex \
      texlive-latex-extra \
      texlive-music \
      texlive-lang-european \
      fonts-freefont-otf \
      fontconfig \
 && rm -rf /var/lib/apt/lists/*

ENV TEXMFVAR=/tmp/texmf-var
WORKDIR /work
ENTRYPOINT ["lualatex", "-shell-escape", "-interaction=nonstopmode", "-halt-on-error"]
