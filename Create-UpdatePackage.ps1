param(
    [Parameter(Mandatory=$true)][ValidateSet("win11","win10")][string]$Channel,
    [Parameter(Mandatory=$true)][string]$Version,
    [string]$SourceFolder = "",
    [string]$NotesAr      = "",
    [string]$NotesEn      = "New performance & stability update.",
    [string]$GitHubUser   = "mustafaalhaj",
    [string]$RepoName     = "Mustafa_Edition_Updater_Windows_11"
)

$ErrorActionPreference = "Stop"
$RepoDir      = $PSScriptRoot
if (-not $SourceFolder) { $SourceFolder = Join-Path $RepoDir "sample_update" }
$OutDir      = Join-Path $RepoDir "dist"
$ManifestPath = Join-Path $RepoDir "manifest.json"
if (-not (Test-Path (Join-Path $SourceFolder "apply.ps1"))) {
    throw "SourceFolder MUST contain apply.ps1 ($SourceFolder)"
}

New-Item -ItemType Directory -Path $OutDir -Force | Out-Null
$tag     = "$Channel-v$Version"
$zipName = "Mustafa_$($Channel.ToUpper())_Update_v$Version.zip"
$zipPath = Join-Path $OutDir $zipName
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

Compress-Archive -Path (Join-Path $SourceFolder "*") -DestinationPath $zipPath -CompressionLevel Optimal
$sha = (Get-FileHash -Path $zipPath -Algorithm SHA256).Hash.ToUpper()
$url = "https://github.com/$GitHubUser/$RepoName/releases/download/$tag/$zipName"

$m = Get-Content -Path $ManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
$m.channels.$Channel.version      = $Version
$m.channels.$Channel.release_date = (Get-Date).ToString("yyyy-MM-dd")
$m.channels.$Channel.download_url = $url
$m.channels.$Channel.sha256       = $sha
$m.channels.$Channel.notes_ar     = $NotesAr
$m.channels.$Channel.notes_en     = $NotesEn
$m | ConvertTo-Json -Depth 6 | Set-Content -Path $ManifestPath -Encoding UTF8

Write-Host "`n[OK] Package Built : $zipPath" -ForegroundColor Green
Write-Host "[OK] SHA-256       : $sha" -ForegroundColor Cyan
Write-Host "[OK] Release Tag   : $tag" -ForegroundColor Yellow
Write-Host "[OK] Manifest Updated Automatically -> $ManifestPath" -ForegroundColor Green
Write-Host "`nNEXT STEPS ON GITHUB:" -ForegroundColor White
Write-Host "1. Create a Release with tag '$tag' and upload '$zipName'."
Write-Host "2. Commit & push the updated 'manifest.json' to main branch."

