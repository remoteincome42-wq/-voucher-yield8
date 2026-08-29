#!/usr/bin/env bash
# One-click publish to GitHub.
# Just double-click this file (or run: bash publish.sh) and follow the prompts.
set -e

echo "=== Voucher Yield: Publish to GitHub ==="
echo ""
echo "First, go to https://github.com/new and create a NEW, EMPTY repository"
echo "(don't check any of the 'add a README / .gitignore / license' boxes)."
echo ""
read -p "Paste the repository URL GitHub gave you (e.g. https://github.com/you/voucher-yield.git): " REPO_URL

if [ -z "$REPO_URL" ]; then
  echo "No URL entered — stopping."
  exit 1
fi

cd "$(dirname "$0")"

if [ ! -d ".git" ]; then
  git init -q
fi

git add -A
git commit -q -m "Publish Voucher Yield" || echo "(nothing new to commit, continuing)"
git branch -M main

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REPO_URL"
else
  git remote add origin "$REPO_URL"
fi

echo ""
echo "Pushing to GitHub — you may be asked to sign in."
echo "If GitHub rejects a password, use a Personal Access Token instead:"
echo "GitHub -> Settings -> Developer settings -> Personal access tokens"
echo ""

git push -u origin main

echo ""
echo "Done! Refresh your GitHub repo page to see the files."
