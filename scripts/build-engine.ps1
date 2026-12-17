param(
    [switch]$SkipBootstrap,
    [switch]$SkipBuild
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$lockPath = Join-Path $repoRoot "engine/servo.lock"
$lock = Get-Content $lockPath -Raw | ConvertFrom-Json

if ($lock.commit -notmatch '^[0-9a-f]{40}$') {
    throw "engine/servo.lock must contain a full 40-character commit SHA."
}

$engineDir = Join-Path $repoRoot ".cache/servo"

if (-not (Test-Path (Join-Path $engineDir ".git"))) {
    if (Test-Path $engineDir) {
        Remove-Item $engineDir -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path (Split-Path $engineDir) | Out-Null
    git clone --filter=blob:none $lock.repository $engineDir
    if ($LASTEXITCODE -ne 0) { throw "Could not clone Servo." }
}

git -C $engineDir fetch --depth 1 origin $lock.commit
if ($LASTEXITCODE -ne 0) { throw "Could not fetch pinned Servo revision." }

git -C $engineDir checkout --detach $lock.commit
if ($LASTEXITCODE -ne 0) { throw "Could not check out pinned Servo revision." }

Push-Location $engineDir
try {
    if (-not $SkipBootstrap) {
        .\mach fetch
        if ($LASTEXITCODE -ne 0) { throw "Servo dependency fetch failed." }
        .\mach bootstrap-gstreamer
        if ($LASTEXITCODE -ne 0) { throw "Servo GStreamer bootstrap failed." }
    }
    & (Join-Path $repoRoot "scripts/apply-patches.ps1") -EnginePath $engineDir
    if ($LASTEXITCODE -ne 0) { throw "Applying STGR Servo patches failed." }

    if (-not $SkipBuild) {
        .\mach build --locked --profile release
        if ($LASTEXITCODE -ne 0) { throw "Servo release build failed." }
    }
}
finally {
    Pop-Location
}
