param(
    [string]$Message = "Sync Obsidian vault"
)

$ErrorActionPreference = "Stop"
$Vault = "C:\Users\ROG\obsidian-vault"

Set-Location -LiteralPath $Vault

git pull --rebase

$status = git status --porcelain
if (-not $status) {
    Write-Host "Vault is already up to date."
    exit 0
}

git add -A
git commit -m $Message
git push

Write-Host "Vault synced."
