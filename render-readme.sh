#!/bin/sh
# render-readme.sh [--check] - README.md from README.tmpl: {{VERSION}} is VERSION (v0.1.1), {{NUMBER}} the same
# without the v (0.1.1, as in file names). --check fails when README.md is not what README.tmpl renders to.
set -eu
cd "$(dirname "$0")"
v=$(tr -d ' \n' < VERSION)
case $v in v[0-9]*.[0-9]*.[0-9]*) ;; *) echo "render-readme.sh: VERSION is '$v', not vX.Y.Z" >&2; exit 1 ;; esac
out=$(sed -e "s/{{VERSION}}/$v/g" -e "s/{{NUMBER}}/${v#v}/g" README.tmpl)
if [ "${1:-}" = --check ]; then
  printf '%s\n' "$out" | cmp -s - README.md || { echo "render-readme.sh: README.md is stale: run ./render-readme.sh" >&2; exit 1; }
else
  printf '%s\n' "$out" > README.md
fi
