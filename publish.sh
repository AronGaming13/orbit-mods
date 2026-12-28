#!/bin/bash
# Puts this folder on GitHub (first run) or sends new changes (later runs).
set -e; cd "$(dirname "$0")"
gh auth status >/dev/null 2>&1 || { echo "Not logged in to GitHub yet: gh auth login"; exit 1; }
me=$(gh api user -q .login); id=$(gh api user -q .id)
[ -d .git ] || git init -qb main
git config user.name "$me"; git config user.email "$id+$me@users.noreply.github.com"   # keeps the real email private
gh auth setup-git
git add index.json README.md publish.sh
git diff --cached --quiet || git commit -qm "${1:-Update mods}"
git remote get-url origin >/dev/null 2>&1 || gh repo create orbit-mods --public --source . --description "Mod packs for Orbit Launcher"
git push -qu origin main; echo "https://github.com/$me/orbit-mods"
