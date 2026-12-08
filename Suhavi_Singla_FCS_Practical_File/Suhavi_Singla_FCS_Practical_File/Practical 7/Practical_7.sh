#!/usr/bin/env bash
# Practical 7: Version control with Git
set -e

rm -rf ~/git_demo
mkdir -p ~/git_demo
cd ~/git_demo

git init -b main
git config user.name "Suhavi Singla"
git config user.email "suhavi.singla@example.com"
git config --list

echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status -s

git add README.md app.js
git status -s
git commit -m "Initial commit: Add README.md and app.js"
git status

echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"

git log --oneline
git log --stat
git log --graph --oneline
