#!/usr/bin/env bash
#
# new-project.sh — scaffold a new project constitution under projects/.
#
# Usage:
#   scripts/new-project.sh "Project Display Name" [slug]
#
# Creates projects/<slug>/ from templates/project/, with the display name
# filled into the SDD title. If no slug is given, one is derived from the name.
# The rest of the constitution is left as prose prompts for a human to fill in.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE="$REPO_ROOT/templates/project"

if [ "$#" -lt 1 ] || [ -z "${1:-}" ]; then
  echo "Usage: scripts/new-project.sh \"Project Display Name\" [slug]" >&2
  exit 1
fi

NAME="$1"

# Derive a slug from the name unless one was passed explicitly.
if [ "$#" -ge 2 ] && [ -n "${2:-}" ]; then
  SLUG="$2"
else
  SLUG="$(printf '%s' "$NAME" \
    | tr '[:upper:]' '[:lower:]' \
    | sed -e 's/[^a-z0-9]\+/-/g' -e 's/^-//' -e 's/-$//')"
fi

if [ -z "$SLUG" ]; then
  echo "Error: could not derive a usable slug from \"$NAME\". Pass one explicitly." >&2
  exit 1
fi

DEST="$REPO_ROOT/projects/$SLUG"

if [ -e "$DEST" ]; then
  echo "Error: projects/$SLUG already exists. Choose another slug." >&2
  exit 1
fi

if [ ! -d "$TEMPLATE" ]; then
  echo "Error: template not found at $TEMPLATE." >&2
  exit 1
fi

cp -r "$TEMPLATE" "$DEST"

# Fill the display name into the SDD title.
SDD="$DEST/SDD.md"
tmp="$(mktemp)"
sed "s/<Your project name>/$NAME/" "$SDD" > "$tmp"
mv "$tmp" "$SDD"

echo "Created projects/$SLUG/ from the template."
echo
echo "Next:"
echo "  1. Fill in $SDD (replace the italicised prompts, keep the section numbers)."
echo "  2. Point the Baker Oracle MCP at project \"$SLUG\" for this repo's sessions."
echo "  3. Commit projects/$SLUG/ to main."
