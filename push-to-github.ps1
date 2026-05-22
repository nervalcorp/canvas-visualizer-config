# ============================================================
# Canvas Visualizer Config — GitHub Push Script (PowerShell)
# Run this from the directory containing index.html, README.md, .gitignore
# ============================================================
#
# PREREQUISITES:
#   1. Git installed (https://git-scm.com)
#   2. GitHub CLI installed (https://cli.github.com) OR a personal access token
#   3. Authenticated to GitHub (run: gh auth login)
#
# USAGE:
#   cd C:\path\to\canvas-visualizer-config
#   .\push-to-github.ps1
#
# ============================================================

$ErrorActionPreference = "Stop"

$repoName = "canvas-visualizer-config"
$orgName = "nervalcorp"
$fullRepo = "$orgName/$repoName"
$description = "Canvas Print Visualizer & Calculator — Production spec tool for wide-format canvas printing"

Write-Host ""
Write-Host "============================================" -ForegroundColor Red
Write-Host "  Canvas Visualizer Config — GitHub Push" -ForegroundColor White
Write-Host "============================================" -ForegroundColor Red
Write-Host ""

# Step 1: Create the repo on GitHub (if it doesn't exist)
Write-Host "[1/5] Creating repository on GitHub..." -ForegroundColor Yellow
try {
    gh repo create $fullRepo --private --description $description 2>$null
    Write-Host "  ✓ Repository created: github.com/$fullRepo" -ForegroundColor Green
} catch {
    Write-Host "  → Repository may already exist, continuing..." -ForegroundColor Cyan
}

# Step 2: Initialize local git repo
Write-Host "[2/5] Initializing local repository..." -ForegroundColor Yellow
if (-Not (Test-Path ".git")) {
    git init
    Write-Host "  ✓ Git initialized" -ForegroundColor Green
} else {
    Write-Host "  → Already initialized" -ForegroundColor Cyan
}

# Step 3: Configure author
Write-Host "[3/5] Configuring author..." -ForegroundColor Yellow
git config user.name "John L."
git config user.email "john@nervalcorp.com"
Write-Host "  ✓ Author: John L." -ForegroundColor Green

# Step 4: Add files and commit
Write-Host "[4/5] Staging and committing files..." -ForegroundColor Yellow
git add -A
git commit -m "Initial commit — Canvas Print Visualizer & Calculator

- Full standalone HTML app (index.html)
- 5/8 and 1-1/8 inch stretcher bar support
- SB1/SB2 stretch bleed calculations
- Floater frame support (5/8 inch only)
- Auto-rotation for optimal roll efficiency
- 1-up through 4-up layout detection
- Zoom + drag-to-pan roll layout visualizer
- Canvas 3D preview and cross-section views
- PDF export with inline SVG diagrams
- Configurable size rules (min 6 in, max 80 in)
- Responsive design (desktop + tablet + mobile)

Author: John L. @ Nerval Corp"
Write-Host "  ✓ Files committed" -ForegroundColor Green

# Step 5: Push to GitHub
Write-Host "[5/5] Pushing to GitHub..." -ForegroundColor Yellow
git branch -M main
git remote remove origin 2>$null
git remote add origin "https://github.com/$fullRepo.git"
git push -u origin main
Write-Host "  ✓ Pushed to github.com/$fullRepo" -ForegroundColor Green

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  Done! View at:" -ForegroundColor White
Write-Host "  https://github.com/$fullRepo" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
