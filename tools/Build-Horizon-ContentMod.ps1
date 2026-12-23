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

if (!(Test-Path $lootSource -PathType Container)) { throw "Missing source loot tables: $lootSource" }
if (!(Test-Path $itemTagsSource -PathType Container)) { throw "Missing source item tags: $itemTagsSource" }
if (!(Test-Path (Join-Path $modRoot "horizon-mod.toml") -PathType Leaf)) { throw "Missing horizon-mod.toml in $modRoot" }

New-Item -ItemType Directory -Force -Path $lootTarget | Out-Null
New-Item -ItemType Directory -Force -Path $itemTagsTarget | Out-Null
Get-ChildItem -LiteralPath $lootTarget -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force
Get-ChildItem -LiteralPath $itemTagsTarget -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force

Copy-Item -Path (Join-Path $lootSource "*") -Destination $lootTarget -Recurse -Force
Copy-Item -Path (Join-Path $itemTagsSource "*") -Destination $itemTagsTarget -Recurse -Force

$lootFiles = @(Get-ChildItem -LiteralPath $lootTarget -Filter "*.json" -File -Recurse)
$tagFiles = @(Get-ChildItem -LiteralPath $itemTagsTarget -Filter "*.json" -File -Recurse)
if ($lootFiles.Count -eq 0) { throw "No loot-table JSON files were copied." }
if ($tagFiles.Count -eq 0) { throw "No item-tag JSON files were copied." }

foreach ($file in @($lootFiles) + @($tagFiles)) {
    try {
        Get-Content -LiteralPath $file.FullName -Raw | ConvertFrom-Json | Out-Null
    } catch {
        throw "Invalid JSON in $($file.FullName): $($_.Exception.Message)"
    }
}

Write-Host "Validated and copied $($lootFiles.Count) loot tables and $($tagFiles.Count) item tags into $modRoot"

if ($Build) {
    Push-Location $modRoot
    try {
        if (!(Get-Command cargo -ErrorAction SilentlyContinue)) { throw "Rust/Cargo not found. Install Rust and cargo-horizon-mod first." }
        cargo horizon-mod build
        if ($LASTEXITCODE -ne 0) { throw "cargo horizon-mod build failed with exit code $LASTEXITCODE" }

        $artifact = Join-Path $modRoot "target\horizon-mod\pillars_of_fortune.hmod"
        if (!(Test-Path $artifact -PathType Leaf)) { throw "Build reported success but expected artifact is missing: $artifact" }
        cargo horizon-mod check $artifact
        if ($LASTEXITCODE -ne 0) { throw "cargo horizon-mod check failed with exit code $LASTEXITCODE" }
        Write-Host "Built and validated: $artifact"
    } finally {
        Pop-Location
    }
} else {
    Write-Host "Content data is ready. Build with cargo horizon-mod build, or use --dev-mod pointing to horizon-content-mod."
}
