# Casa do Computador Tech - Deploy Script
# Usage: .\deploy.ps1
# Faz commit, push e deploy via Cloudflare Pages

$ErrorActionPreference = "Stop"
$REPO = "hyuugayoda/SiteCasadocomputador"
$BRANCH = "main"

Write-Host "`n🖥️  Casa do Computador Tech - Deploy" -ForegroundColor Green
Write-Host ("=" * 50) -ForegroundColor Gray

# Step 1: Stage all changes
Write-Host "`n[1/3] Staging changes..." -ForegroundColor Cyan
git add .

$status = git status --porcelain
if (-not $status) {
    Write-Host "  ℹ️  No changes to commit." -ForegroundColor Yellow
} else {
    # Step 2: Commit
    Write-Host "`n[2/3] Committing changes..." -ForegroundColor Cyan
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm"
    git commit --no-verify -m "deploy: update site - $timestamp"

    if ($LASTEXITCODE -ne 0) {
        Write-Host "`n❌ Commit failed." -ForegroundColor Red
        exit 1
    }
}

# Step 3: Push
Write-Host "`n[3/3] Pushing to GitHub..." -ForegroundColor Cyan
git push origin $BRANCH

if ($LASTEXITCODE -ne 0) {
    Write-Host "`n❌ Push failed." -ForegroundColor Red
    exit 1
}

Write-Host "`n" + ("=" * 50) -ForegroundColor Gray
Write-Host "✅ Deploy concluído! Cloudflare Pages fará o deploy automático." -ForegroundColor Green
Write-Host "`nRepo: https://github.com/$REPO" -ForegroundColor White
Write-Host "Site:  https://sitecasadocomputador.pages.dev" -ForegroundColor White
