#!/usr/bin/env bash
# Default: local Git only. Optional --push creates a NEW private repo after rights review.
set -euo pipefail
umask 077
cd "$(dirname "$0")"
ROOT="$PWD"
MODE="${1:-}"
if [ "$#" -gt 1 ] || { [ -n "$MODE" ] && [ "$MODE" != '--push' ]; }; then
    echo 'Usage: bash INIT_PRIVATE_VAULT.command [--push]'; exit 2
fi
shasum -a 256 -c SHA256SUMS.txt
if [ ! -d .git ]; then
    if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        echo 'STOP: folder is inside another Git repository'; exit 1
    fi
    git init -b main
    git add -- README.md .gitignore core evidence tests SHA256SUMS.txt REPRODUCE.command INIT_PRIVATE_VAULT.command
    git diff --cached --check
    git commit -m 'archive: endpoint synchronization research evidence (2026-12-10)'
fi
[ "$(git rev-parse --show-toplevel)" = "$ROOT" ]
[ -z "$(git status --porcelain)" ] || { echo 'STOP: working tree not clean'; exit 1; }
# Validate that tracked content equals this package manifest + manifest itself.
EXPECTED="$( { awk '{print $2}' SHA256SUMS.txt; echo SHA256SUMS.txt; } | LC_ALL=C sort )"
ACTUAL="$(git ls-files | LC_ALL=C sort)"
[ "$EXPECTED" = "$ACTUAL" ] || { echo 'STOP: unexpected tracked files'; exit 1; }
if [ -z "$MODE" ]; then
    echo 'PASS: local Git archive initialized; nothing uploaded'
    git log -1 --format='%H %s'
    exit 0
fi
# The --push argument is explicit permission for this new private repository only.
command -v gh >/dev/null
export GH_PAGER=cat
gh auth status
OWNER="$(gh api user --jq .login)"
REPO="$OWNER/Rotary-Control-Research-Vault"
if [ -n "$(git remote)" ]; then
    echo 'STOP: a remote already exists; inspect it manually'; exit 1
fi
if gh repo view "$REPO" --json name >/dev/null 2>&1; then
    echo 'STOP: repository name already exists; no change made'; exit 1
fi
gh repo create "$REPO" --private
[ "$(gh repo view "$REPO" --json visibility --jq .visibility)" = 'PRIVATE' ]
URL="$(gh repo view "$REPO" --json url --jq .url)"
[ "$URL" = "https://github.com/$REPO" ]
git remote add origin "$URL.git"
[ "$(gh repo view "$REPO" --json visibility --jq .visibility)" = 'PRIVATE' ]
git push -u origin HEAD:refs/heads/main
LOCAL="$(git rev-parse HEAD)"
REMOTE="$(git ls-remote origin refs/heads/main | awk '{print $1}')"
[ "$LOCAL" = "$REMOTE" ]
[ "$(gh repo view "$REPO" --json visibility --jq .visibility)" = 'PRIVATE' ]
echo 'PASS: new private repository verified'
echo "Commit: $LOCAL"
echo "$URL"
