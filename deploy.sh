#!/bin/bash
# =============================================================
#  Food Price Predictor — Git Setup & Push Script
#  GitHub username: Sulekimya
#  Run this script from:  C:\Users\hp\OneDrive\Desktop\anotherone\
#  Usage: bash deploy.sh
# =============================================================

echo ""
echo "======================================================"
echo "  Food Price Predictor — Git Deployment Script"
echo "  GitHub: Sulekimya"
echo "======================================================"
echo ""

# ── Configurable ──────────────────────────────────────────
GITHUB_USER="Sulekimya"
BACKEND_REPO="tsbackground"
FRONTEND_REPO="tsfrontend"

# ── Step 1: Push BACKEND ──────────────────────────────────
echo "🔧  [1/2] Setting up BACKEND repo..."
echo ""

cd backend || { echo "❌  ERROR: 'backend' folder not found. Run this script from the 'anotherone' directory."; exit 1; }

# Init git if not already
if [ ! -d ".git" ]; then
  git init
  echo "✅  Git initialised in backend/"
fi

# Stage all files
git add .

# Commit
git commit -m "🚀 Initial commit: Food Price Predictor backend API" 2>/dev/null || \
git commit -m "🔄 Update: Food Price Predictor backend" --allow-empty

# Set branch to main
git branch -M main

# Add remote (remove old one first if exists)
git remote remove origin 2>/dev/null
git remote add origin "https://github.com/${GITHUB_USER}/${BACKEND_REPO}.git"

echo ""
echo "📌  Backend remote set to:"
echo "    https://github.com/${GITHUB_USER}/${BACKEND_REPO}.git"
echo ""
echo "⬆️   Pushing backend to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
  echo "✅  Backend pushed successfully!"
else
  echo ""
  echo "⚠️   Push failed. Make sure you have:"
  echo "    1. Created the repo at: https://github.com/new"
  echo "       Name: ${BACKEND_REPO}  (keep it EMPTY — no README)"
  echo "    2. Used a Personal Access Token as your password"
  echo "       Get one at: https://github.com/settings/tokens"
  echo "       Required scope: repo"
fi

echo ""

# ── Step 2: Push FRONTEND ─────────────────────────────────
echo "🎨  [2/2] Setting up FRONTEND repo..."
echo ""

cd ../frontend || { echo "❌  ERROR: 'frontend' folder not found."; exit 1; }

if [ ! -d ".git" ]; then
  git init
  echo "✅  Git initialised in frontend/"
fi

git add .

git commit -m "🚀 Initial commit: Food Price Predictor frontend" 2>/dev/null || \
git commit -m "🔄 Update: Food Price Predictor frontend" --allow-empty

git branch -M main

git remote remove origin 2>/dev/null
git remote add origin "https://github.com/${GITHUB_USER}/${FRONTEND_REPO}.git"

echo ""
echo "📌  Frontend remote set to:"
echo "    https://github.com/${GITHUB_USER}/${FRONTEND_REPO}.git"
echo ""
echo "⬆️   Pushing frontend to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
  echo "✅  Frontend pushed successfully!"
else
  echo ""
  echo "⚠️   Push failed. Make sure you have:"
  echo "    1. Created the repo at: https://github.com/new"
  echo "       Name: ${FRONTEND_REPO}  (keep it EMPTY — no README)"
fi

# ── Done ──────────────────────────────────────────────────
cd ..
echo ""
echo "======================================================"
echo "  🎉  DONE! Both repos pushed."
echo "======================================================"
echo ""
echo "📋  NEXT STEPS:"
echo ""
echo "  BACKEND (Render.com — free Python hosting):"
echo "  1. Go to https://render.com → New → Web Service"
echo "  2. Connect GitHub → select '${BACKEND_REPO}'"
echo "  3. Render auto-reads render.yaml → click Deploy"
echo "  4. Copy your Render URL (e.g. https://foodpredictor-backend.onrender.com)"
echo ""
echo "  FRONTEND (GitHub Pages — free static hosting):"
echo "  1. Go to https://github.com/${GITHUB_USER}/${FRONTEND_REPO}/settings/pages"
echo "  2. Source → Deploy from branch → main → / (root) → Save"
echo "  3. Your frontend live at:"
echo "     https://${GITHUB_USER}.github.io/${FRONTEND_REPO}/"
echo ""
echo "  CONNECT FRONTEND TO BACKEND:"
echo "  In frontend/js/app.js, update line 4:"
echo "    : 'https://YOUR-RENDER-URL.onrender.com';"
echo "  Then push frontend again."
echo ""
echo "  NETLIFY (alternative for frontend):"
echo "  1. Go to https://app.netlify.com → Add new site → Import from Git"
echo "  2. Select '${FRONTEND_REPO}' → Deploy"
echo ""
