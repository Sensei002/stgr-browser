param(
    [string]$EnginePath = ".cache/servo"
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot

if ([System.IO.Path]::IsPathRooted($EnginePath)) {
    $engineDir = $EnginePath
} else {
    $engineDir = Join-Path $repoRoot $EnginePath
}

if (-not (Test-Path (Join-Path $engineDir ".git"))) {
    throw "Engine source was not found at '$engineDir'. Clone/check out the pinned Servo revision first."
}

$patchDir = Join-Path $repoRoot "patches/servo"
$patches = @(Get-ChildItem -Path $patchDir -Filter "*.patch" -File | Sort-Object Name)

if ($patches.Count -eq 0) {
    Write-Host "No STGR Servo patches found."
    exit 0
}

foreach ($patch in $patches) {
    Write-Host "Checking $($patch.Name)..."
    git -C $engineDir apply --check --verbose $patch.FullName
    if ($LASTEXITCODE -ne 0) {
        throw "Patch check failed for '$($patch.Name)'. The engine source may have drifted or the patch may already be applied."
    }
}

foreach ($patch in $patches) {
    Write-Host "Applying $($patch.Name)..."
    git -C $engineDir apply --verbose $patch.FullName
    if ($LASTEXITCODE -ne 0) {
        throw "Could not apply '$($patch.Name)'."
    }
}

Write-Host "All STGR Servo patches applied successfully."
