#!/bin/sh
set -eu

for pass in 1 2; do
  echo "PDF build: pass ${pass}/2"
  lualatex -shell-escape -interaction=nonstopmode -halt-on-error "$@"
done
