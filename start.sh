#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p gtemp

if ! docker image inspect compline-tex >/dev/null 2>&1; then
  docker build -t compline-tex .
fi

user_options=(--user "$(id -u):$(id -g)")
if [[ $(docker --version) == *podman* ]]; then
  user_options+=(--userns=keep-id)
fi

if [[ $# -eq 0 ]]; then
  set -- dom_compl.tex
fi

docker run --rm \
  "${user_options[@]}" \
  -v "$PWD:/work" \
  compline-tex "$@"
