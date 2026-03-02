# 把 openclaw-docs 推送到 GitHub 并在主仓库中改为子模块
# 用法: .\setup-openclaw-docs-submodule.ps1 -RepoUrl "https://github.com/你的用户名/openclaw-docs.git"
# 先到 GitHub 新建空仓库 openclaw-docs，不要勾选 README

param(
    [Parameter(Mandatory = $true)]
    [string]$RepoUrl
)

$ErrorActionPreference = "Stop"
$SkillsRoot = $PSScriptRoot
$OpenClawPath = Join-Path $SkillsRoot ".cursor\skills\openclaw-docs"
$OpenClawPathRelative = ".cursor/skills/openclaw-docs"
$GitModules = Join-Path $SkillsRoot ".gitmodules"

# Folder missing: already submodule or not yet added
if (-not (Test-Path $OpenClawPath)) {
    if (Test-Path $GitModules) {
        $content = Get-Content $GitModules -Raw
        if ($content -match "openclaw-docs") {
            Write-Host "Submodule already configured. Run:" -ForegroundColor Yellow
            Write-Host "  git submodule update --init -- .cursor/skills/openclaw-docs" -ForegroundColor White
            exit 0
        }
    }
    Write-Host "Folder missing; adding as submodule (content already on GitHub)..." -ForegroundColor Cyan
    Set-Location $SkillsRoot
    $cursorSkills = Join-Path $SkillsRoot ".cursor\skills"
    if (-not (Test-Path $cursorSkills)) { New-Item -ItemType Directory -Path $cursorSkills -Force | Out-Null }
    git submodule add $RepoUrl $OpenClawPathRelative
    git add .gitmodules $OpenClawPathRelative
    git commit -m "Add openclaw-docs as submodule"
    Write-Host "Done. Run 'git push' to push the main repo." -ForegroundColor Green
    exit 0
}

Write-Host "1. Adding remote and pushing openclaw-docs..." -ForegroundColor Cyan
Set-Location $OpenClawPath
try { git remote remove origin 2>$null } catch { }
try { git remote add origin $RepoUrl 2>$null } catch { }
git remote set-url origin $RepoUrl
git push -u origin main

Write-Host "2. Removing folder and adding as submodule in main repo..." -ForegroundColor Cyan
Set-Location $SkillsRoot
try {
    Remove-Item -Recurse -Force $OpenClawPath
} catch {
    Write-Host ""
    Write-Host "Folder is in use (e.g. Cursor has it open). Please:" -ForegroundColor Yellow
    Write-Host "  1. Close any open files under .cursor/skills/openclaw-docs" -ForegroundColor Yellow
    Write-Host "  2. Close the folder in Cursor sidebar or exit Cursor" -ForegroundColor Yellow
    Write-Host "  3. Run this script again. Content is already on GitHub." -ForegroundColor Yellow
    Write-Host ""
    exit 1
}
git submodule add $RepoUrl $OpenClawPathRelative

Write-Host "3. Committing main repo..." -ForegroundColor Cyan
git add .gitmodules $OpenClawPathRelative
git commit -m "Add openclaw-docs as submodule"

Write-Host "Done. Run 'git push' to push the main repo." -ForegroundColor Green
