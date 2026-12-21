param(
    [string]$message = "Update DSA solutions and progress"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

Write-Host "Updating progress..." -ForegroundColor Cyan

& "$PSScriptRoot/update-progress.ps1"

git add .
if ($LASTEXITCODE -ne 0) {
    throw "Git add failed."
}

git diff --cached --quiet

if ($LASTEXITCODE -eq 0) {
    Write-Host "No new changes to save."
    return
}

git commit -m $message
if ($LASTEXITCODE -ne 0) {
    throw "Git commit failed."
}

git push origin main
if ($LASTEXITCODE -ne 0) {
    throw "Git push failed."
}

Write-Host "GitHub updated successfully!" -ForegroundColor Green
