#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${1:-rest-api}"
VISIBILITY="${2:-public}"
GH="${GH_BIN:-gh}"

if ! command -v "$GH" >/dev/null 2>&1; then
  echo "GitHub CLI (gh) not found. Install from https://cli.github.com/ or set GH_BIN."
  exit 1
fi

if ! "$GH" auth status >/dev/null 2>&1; then
  echo "Log in to GitHub first:"
  "$GH" auth login -h github.com -p https -w
fi

cd "$(dirname "$0")/.."

if "$GH" repo view "$REPO_NAME" >/dev/null 2>&1; then
  echo "Repository $REPO_NAME already exists."
else
  "$GH" repo create "$REPO_NAME" --"$VISIBILITY" --source=. --remote=origin --description "Spring Boot REST API with Auth0 OAuth2"
fi

git push -u origin main
echo "Done: https://github.com/$("$GH" api user -q .login)/$REPO_NAME"
