param([switch]$Build)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceData = Join-Path $repoRoot "datapacks\jkpof\data\jkpof"
$modRoot = Join-Path $repoRoot "horizon-content-mod"
$targetData = Join-Path $modRoot "data\jkpof"
$lootSource = Join-Path $sourceData "loot_table"
$itemTagsSource = Join-Path $sourceData "tags\item"
$lootTarget = Join-Path $targetData "loot_table"
$itemTagsTarget = Join-Path $targetData "tags\item"
if (!(Test-Path $lootSource)) { throw "Missing source loot tables: $lootSource" }
if (!(Test-Path $itemTagsSource)) { throw "Missing source item tags: $itemTagsSource" }
New-Item -ItemType Directory -Force -Path $lootTarget | Out-Null
New-Item -ItemType Directory -Force -Path $itemTagsTarget | Out-Null
Get-ChildItem -LiteralPath $lootTarget -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force
Get-ChildItem -LiteralPath $itemTagsTarget -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force
Copy-Item -Path (Join-Path $lootSource "*") -Destination $lootTarget -Recurse -Force
Copy-Item -Path (Join-Path $itemTagsSource "*") -Destination $itemTagsTarget -Recurse -Force
$lootCount = (Get-ChildItem -LiteralPath $lootTarget -Filter "*.json" -File -Recurse).Count
$tagCount = (Get-ChildItem -LiteralPath $itemTagsTarget -Filter "*.json" -File -Recurse).Count
Write-Host "Copied $lootCount custom loot tables and $tagCount item tags into $modRoot"
if ($Build) {
    Push-Location $modRoot
    try {
        if (!(Get-Command cargo -ErrorAction SilentlyContinue)) { throw "Rust/Cargo not found. Install Rust and cargo-horizon-mod first." }
        cargo horizon-mod build
        if ($LASTEXITCODE -ne 0) { throw "cargo horizon-mod build failed with exit code $LASTEXITCODE" }
        $artifact = Join-Path $modRoot "target\horizon-mod\pillars_of_fortune.hmod"
        if (Test-Path $artifact) { Write-Host "Built: $artifact" }
    } finally { Pop-Location }
} else { Write-Host "Next: build with cargo horizon-mod, or use --dev-mod pointing to horizon-content-mod." }
