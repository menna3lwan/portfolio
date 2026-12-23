#!/bin/sh
# Publishes a web build to the gh-pages branch, which GitHub Pages serves.
#   flutter build web --release --no-web-resources-cdn --base-href /portfolio/
#   sh scripts/publish.sh build/web
# History is kept: to roll back, revert the last commit on gh-pages and push.
set -eu
build=$(cd "$1" && pwd)
[ -f "$build/index.html" ] || { echo "No index.html in $1" >&2; exit 1; }
source=$(git rev-parse --short HEAD)
work=$(mktemp -d)/pages

git fetch origin gh-pages
git worktree add --detach "$work" origin/gh-pages
(
  cd "$work"
  git rm -rq --ignore-unmatch .
  cp -R "$build/." .
  touch .nojekyll
  git add -A
  git diff --cached --quiet || git commit -qm "Publish $source"
  git push origin HEAD:gh-pages
)
git worktree remove --force "$work"
