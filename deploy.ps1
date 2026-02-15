# Velocity Docs - Automated Deployment Script
Write-Host "Velocity Docs Deployment" -ForegroundColor Cyan
Write-Host "========================" -ForegroundColor Cyan

$deployDir = "C:\web-sites\velocity\docs"

# Step 1: Build
Write-Host "[1/3] Building..." -ForegroundColor Yellow
npm run build
if ($LASTEXITCODE -ne 0) { exit 1 }
Write-Host "Build complete" -ForegroundColor Green

# Step 2: Clear old files
Write-Host "[2/3] Clearing old files..." -ForegroundColor Yellow
Get-ChildItem $deployDir -Exclude ".backup-*" | Remove-Item -Recurse -Force
Write-Host "Cleared" -ForegroundColor Green

# Step 3: Deploy
Write-Host "[3/3] Deploying..." -ForegroundColor Yellow
Copy-Item -Path "build\*" -Destination $deployDir -Recurse -Force
Write-Host "Deployed" -ForegroundColor Green

Write-Host ""
Write-Host "Deployment successful!" -ForegroundColor Green
Write-Host "Site: https://docs.velocitypanel.com" -ForegroundColor Cyan
