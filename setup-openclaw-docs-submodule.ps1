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

if (-not (Test-Path $OpenClawPath)) {
    Write-Error "找不到 .cursor\skills\openclaw-docs"
    exit 1
}

Write-Host "1. 在 openclaw-docs 中添加 remote 并推送..." -ForegroundColor Cyan
Set-Location $OpenClawPath
git remote remove origin 2>$null
git remote add origin $RepoUrl
git push -u origin main

Write-Host "2. 在主仓库中删除原目录并添加为子模块..." -ForegroundColor Cyan
Set-Location $SkillsRoot
Remove-Item -Recurse -Force $OpenClawPath
git submodule add $RepoUrl $OpenClawPath

Write-Host "3. 提交主仓库变更..." -ForegroundColor Cyan
git add .gitmodules $OpenClawPath
git commit -m "Add openclaw-docs as submodule"

Write-Host "完成。可执行 git push 推送主仓库。" -ForegroundColor Green
