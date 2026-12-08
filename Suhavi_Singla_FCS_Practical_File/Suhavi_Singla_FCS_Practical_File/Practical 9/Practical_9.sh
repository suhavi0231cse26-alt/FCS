#!/usr/bin/env bash
# Practical 9: GitHub repository creation and local/remote synchronization
set -e

GITHUB_USER="${1:-YOUR_USERNAME}"
REPO_URL="https://github.com/${GITHUB_USER}/github-sync-demo.git"

rm -rf ~/github-sync-demo
mkdir -p ~/github-sync-demo
cd ~/github-sync-demo

git init
git config user.name "Suhavi Singla"
git config user.email "suhavi.singla@example.com"

echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js

git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin "$REPO_URL"
git remote -v
git log --oneline
git status

echo ""
echo "Next steps (requires GitHub repo & PAT/SSH authentication):"
echo "  git push -u origin main"
echo "  cd ~ && git clone $REPO_URL cloned_project"
echo "  cd ~/cloned_project && echo 'New line' >> README.md && git add README.md && git commit -m 'docs: Update README' && git push"
echo "  cd ~/github-sync-demo && git pull origin main"
