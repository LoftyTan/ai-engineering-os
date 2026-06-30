$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$initScript = Join-Path $repoRoot "scripts/init.ps1"
$doctorScript = Join-Path $repoRoot "scripts/doctor.ps1"
$tmpRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("ai-os-doctor-test-" + [System.Guid]::NewGuid().ToString("N"))
$target = Join-Path $tmpRoot "target-project"

function Invoke-Doctor {
    param(
        [string]$ProjectPath,
        [int]$ExpectedExitCode,
        [string]$ExpectedText
    )

    $outputPath = Join-Path $tmpRoot ("doctor-output-" + [System.Guid]::NewGuid().ToString("N") + ".txt")
    & pwsh -NoProfile -ExecutionPolicy Bypass -File $doctorScript -TargetPath $ProjectPath *> $outputPath
    $actualExitCode = $LASTEXITCODE
    $output = Get-Content -Raw $outputPath

    if ($actualExitCode -ne $ExpectedExitCode) {
        throw "Expected doctor exit code $ExpectedExitCode, got $actualExitCode. Output: $output"
    }

    if ($ExpectedText -and $output -notmatch [regex]::Escape($ExpectedText)) {
        throw "Expected doctor output to contain '$ExpectedText'. Output: $output"
    }
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
Set-Content -Path (Join-Path $target "README.md") -Value "# Target Project" -NoNewline

try {
    if (-not (Test-Path $doctorScript)) {
        throw "Missing doctor script: $doctorScript"
    }

    & $initScript -TargetPath $target -Force | Out-Null

    Invoke-Doctor -ProjectPath $target -ExpectedExitCode 0 -ExpectedText "AI OS doctor OK"

    Set-Content -LiteralPath (Join-Path $target "ai/os.manifest.json") -Value "{}" -NoNewline
    Invoke-Doctor -ProjectPath $target -ExpectedExitCode 1 -ExpectedText "INVALID_MANIFEST_SCHEMA"

    & $initScript -TargetPath $target -Force | Out-Null

    Remove-Item -LiteralPath (Join-Path $target ".cursor") -Recurse -Force
    Invoke-Doctor -ProjectPath $target -ExpectedExitCode 1 -ExpectedText "MISSING_ADAPTER"

    & $initScript -TargetPath $target -Force | Out-Null

    $riskPath = Join-Path $target "ai/control/risk-levels.md"
    $riskText = Get-Content -Raw -LiteralPath $riskPath
    Set-Content -LiteralPath $riskPath -Value ($riskText -replace "\| S2 \|", "| Shared S2 |") -NoNewline
    Invoke-Doctor -ProjectPath $target -ExpectedExitCode 1 -ExpectedText "MISSING_RISK_LEVEL"

    & $initScript -TargetPath $target -Force | Out-Null

    $toolRegistryPath = Join-Path $target "ai/tools/registry.md"
    $toolRegistryText = Get-Content -Raw -LiteralPath $toolRegistryPath
    Set-Content -LiteralPath $toolRegistryPath -Value ($toolRegistryText -replace "\| T4 \|", "| Trust T4 |") -NoNewline
    Invoke-Doctor -ProjectPath $target -ExpectedExitCode 1 -ExpectedText "MISSING_TOOL_TRUST_LEVEL"

    & $initScript -TargetPath $target -Force | Out-Null

    Remove-Item -LiteralPath (Join-Path $target "ai/os.manifest.json") -Force
    Invoke-Doctor -ProjectPath $target -ExpectedExitCode 1 -ExpectedText "ai/os.manifest.json"

    Write-Output "doctor.ps1 behavior OK"
}
finally {
    if (Test-Path $tmpRoot) {
        Remove-Item -Recurse -Force $tmpRoot
    }
}
