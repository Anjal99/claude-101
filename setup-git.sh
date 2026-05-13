#!/usr/bin/env bash
# One-shot setup: clean any partial .git state, initialize a fresh repo,
# and print the exact GitHub + Railway commands to finish deploying.
set -e

cd "$(dirname "$0")"
echo "→ Working in: $(pwd)"
echo ""

# Step 1: nuke any half-initialized .git left over from the sandbox
if [ -d ".git" ]; then
  echo "→ Removing partial .git/ directory..."
  rm -rf .git
fi

# Step 2: fresh init + commit
echo "→ Initializing fresh git repo..."
git init -b main -q
git add .
git commit -m "Initial commit: Claude from Zero v1" -q

echo ""
echo "✓ Done. Repo is clean and committed."
echo ""
git log --oneline
echo ""
echo "─────────────────────────────────────────────────────────"
echo " Next steps — copy/paste these into your terminal:"
echo "─────────────────────────────────────────────────────────"
echo ""
echo "  1. Create an empty repo on GitHub:"
echo "     → https://github.com/new   (name it: claude-from-zero, no README/license)"
echo ""
echo "  2. Connect it and push (replace <YOUR_USERNAME>):"
echo ""
echo "     git remote add origin https://github.com/<YOUR_USERNAME>/claude-from-zero.git"
echo "     git push -u origin main"
echo ""
echo "  3. Deploy on Railway:"
echo "     → https://railway.app  →  New Project  →  Deploy from GitHub repo"
echo "     → Pick claude-from-zero"
echo "     → Railway auto-runs:  npm install && npm start"
echo "     → Settings  →  Generate Domain  to get a public URL"
echo ""
echo "  4. Every future change:"
echo ""
echo "     git add ."
echo "     git commit -m \"your message\""
echo "     git push"
echo ""
echo "─────────────────────────────────────────────────────────"
