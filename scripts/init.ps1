param(
    [string]$TargetPath = ".",
    [string]$PackagePath,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

function Resolve-FullPath {
    param([string]$Path)

    if ([System.IO.Path]::IsPathRooted($Path)) {
        return [System.IO.Path]::GetFullPath($Path)
    }

    return [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $Path))
}

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
if (-not $PackagePath) {
    $PackagePath = Join-Path $repoRoot "template"
}

$source = Resolve-FullPath $PackagePath
$target = Resolve-FullPath $TargetPath
$doctorSource = Join-Path $repoRoot "scripts/doctor.ps1"
$doctorDest = Join-Path $target "scripts/doctor.ps1"

if (-not (Test-Path -LiteralPath $source)) {
    throw "AI Engineering OS package not found: $source"
}

if (-not (Test-Path -LiteralPath $doctorSource)) {
    throw "AI Engineering OS doctor script not found: $doctorSource"
}

New-Item -ItemType Directory -Force -Path $target | Out-Null

$conflicts = @()
Get-ChildItem -Force -LiteralPath $source | ForEach-Object {
    if ($_.Name -eq "README.md") {
        return
    }

    $dest = Join-Path $target $_.Name
    if ((Test-Path -LiteralPath $dest) -and -not $Force) {
        $conflicts += $_.Name
    }
}

if ((Test-Path -LiteralPath $doctorDest) -and -not $Force) {
    $conflicts += "scripts/doctor.ps1"
}

if ($conflicts.Count -gt 0) {
    $list = $conflicts -join ", "
    throw "Target already contains AI OS paths: $list. Re-run with -Force to overwrite/merge."
}

Get-ChildItem -Force -LiteralPath $source | ForEach-Object {
    if ($_.Name -eq "README.md") {
        return
    }

    Copy-Item -LiteralPath $_.FullName -Destination $target -Recurse -Force
}

New-Item -ItemType Directory -Force -Path (Split-Path -Parent $doctorDest) | Out-Null
Copy-Item -LiteralPath $doctorSource -Destination $doctorDest -Force

Write-Output "AI Engineering OS installed to $target"
Write-Output "Next: ask your agent to read AGENTS.md and execute ai/prompts/bootstrap-audit.md"
