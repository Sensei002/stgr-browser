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

function Replace-Exact {
    param(
        [string]$RelativePath,
        [string]$Before,
        [string]$After
    )

    $target = Join-Path $engineDir $RelativePath
    if (-not (Test-Path $target)) {
        throw "Expected Servo source file was not found: '$target'."
    }

    $source = [System.IO.File]::ReadAllText($target)

    if ($source.Contains($After)) {
        Write-Host "Already applied: $RelativePath"
        return
    }

    $matchCount = [regex]::Matches($source, [regex]::Escape($Before)).Count
    if ($matchCount -ne 1) {
        throw "Expected exactly one source anchor in '$RelativePath', found $matchCount. The pinned Servo source may have changed."
    }

    $updated = $source.Replace($Before, $After)
    [System.IO.File]::WriteAllText($target, $updated, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Applied STGR branding: $RelativePath"
}

# Preserve the upstream file's existing newline convention.
$guiPath = Join-Path $engineDir "ports/servoshell/desktop/gui.rs"
if (-not (Test-Path $guiPath)) {
    throw "Servo GUI source was not found: '$guiPath'."
}
$guiSource = [System.IO.File]::ReadAllText($guiPath)
$newline = if ($guiSource.Contains([string][char]13 + [char]10)) { [string][char]13 + [char]10 } else { [string][char]10 }

$guiAnchor = "        context.egui_ctx.set_fonts(font_definitions);"
$guiStyle = @(
    "        // STGR Browser: apply the dark crimson, near-black, and dark-gold",
    "        // identity to the native browser chrome, without recoloring web pages.",
    "        let mut visuals = egui::Visuals::dark();",
    "        visuals.panel_fill = egui::Color32::from_rgb(16, 16, 18);",
    "        visuals.window_fill = egui::Color32::from_rgb(25, 23, 25);",
    "        visuals.extreme_bg_color = egui::Color32::from_rgb(11, 11, 13);",
    "        visuals.faint_bg_color = egui::Color32::from_rgb(33, 29, 30);",
    "        visuals.code_bg_color = egui::Color32::from_rgb(25, 23, 25);",
    "        visuals.hyperlink_color = egui::Color32::from_rgb(211, 174, 91);",
    "        visuals.override_text_color = Some(egui::Color32::from_rgb(232, 225, 214));",
    "        visuals.selection.bg_fill = egui::Color32::from_rgb(122, 32, 40);",
    "        visuals.selection.stroke.color = egui::Color32::from_rgb(211, 174, 91);",
    "        visuals.window_stroke.color = egui::Color32::from_rgb(57, 48, 51);",
    "        visuals.widgets.noninteractive.bg_fill = egui::Color32::from_rgb(25, 23, 25);",
    "        visuals.widgets.noninteractive.fg_stroke.color =",
    "            egui::Color32::from_rgb(232, 225, 214);",
    "        visuals.widgets.inactive.bg_fill = egui::Color32::from_rgb(33, 29, 30);",
    "        visuals.widgets.inactive.bg_stroke.color = egui::Color32::from_rgb(128, 99, 35);",
    "        visuals.widgets.hovered.bg_fill = egui::Color32::from_rgb(146, 43, 53);",
    "        visuals.widgets.hovered.bg_stroke.color = egui::Color32::from_rgb(211, 174, 91);",
    "        visuals.widgets.active.bg_fill = egui::Color32::from_rgb(95, 23, 30);",
    "        visuals.widgets.active.bg_stroke.color = egui::Color32::from_rgb(211, 174, 91);",
    "        context.egui_ctx.set_visuals(visuals);"
) -join $newline

Replace-Exact -RelativePath "ports/servoshell/desktop/gui.rs" -Before $guiAnchor -After ($guiAnchor + $newline + $guiStyle)
Replace-Exact -RelativePath "ports/servoshell/desktop/headed_window.rs" -Before 'pub(crate) const INITIAL_WINDOW_TITLE: &str = "Servo";' -After 'pub(crate) const INITIAL_WINDOW_TITLE: &str = "STGR Browser";'
Replace-Exact -RelativePath "ports/servoshell/Cargo.toml" -Before 'FileDescription = "ServoShell"' -After 'FileDescription = "STGR Browser"'
Replace-Exact -RelativePath "ports/servoshell/Cargo.toml" -Before 'ProductName = "ServoShell"' -After 'ProductName = "STGR Browser"'

# Replace Servo's built-in new-tab files with STGR-owned, local-only assets.
$resourceProtocolDir = Join-Path $engineDir "resources/resource_protocol"
if (-not (Test-Path $resourceProtocolDir)) {
    throw "Servo resource protocol directory was not found: '$resourceProtocolDir'."
}
foreach ($asset in @("newtab.html", "newtab.css")) {
    $sourceAsset = Join-Path $repoRoot "branding/$asset"
    if (-not (Test-Path $sourceAsset)) {
        throw "STGR new-tab asset is missing: '$sourceAsset'."
    }
    Copy-Item -Path $sourceAsset -Destination (Join-Path $resourceProtocolDir $asset) -Force
    Write-Host "Installed STGR new-tab asset: $asset"
}

Write-Host "All STGR Servo branding edits are present."
