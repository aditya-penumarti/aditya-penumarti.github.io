#!/usr/bin/env bash
# Refresh Google Scholar citations locally, then commit and push if they changed.
# (Scholar blocks GitHub's runners, so this is not done in CI.)
set -euo pipefail
cd "$(dirname "$0")/.."

VENV=.venv-citations
if [ ! -d "$VENV" ]; then
  python3 -m venv "$VENV"
  "$VENV/bin/pip" install -q scholarly pyyaml "bibtexparser<2"
fi

"$VENV/bin/python" bin/update_scholar_citations.py

if git diff --quiet -- _data/citations.yml; then
  echo "Citations unchanged; nothing to commit."
else
  git add _data/citations.yml
  git commit -m "Update Google Scholar citations"
  git push
fi
