$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$scriptPath = Join-Path $repoRoot "scripts/init.ps1"
$tmpRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("ai-os-init-test-" + [System.Guid]::NewGuid().ToString("N"))
$target = Join-Path $tmpRoot "target-project"

New-Item -ItemType Directory -Force -Path $target | Out-Null
Set-Content -Path (Join-Path $target "README.md") -Value "# Existing Project" -NoNewline

try {
    if (-not (Test-Path $scriptPath)) {
        throw "Missing init script: $scriptPath"
    }

    & $scriptPath -TargetPath $target -Force | Out-Null

    $requiredPaths = @(
        "AGENTS.md",
        "CLAUDE.md",
        "AI_OS.md",
        "scripts/doctor.ps1",
        "ai/os.manifest.json",
        "ai/workflow.md",
        "ai/control/risk-levels.md",
        "ai/tools/registry.md",
        "ai/evals/checklist.md"
    )

    foreach ($path in $requiredPaths) {
        $fullPath = Join-Path $target $path
        if (-not (Test-Path $fullPath)) {
            throw "Expected generated path missing: $path"
        }
    }

    $agents = Get-Content -Raw (Join-Path $target "AGENTS.md")
    if ($agents -notmatch "AI Engineering OS") {
        throw "AGENTS.md does not look like the AI Engineering OS entry file."
    }

    $readme = Get-Content -Raw (Join-Path $target "README.md")
    if ($readme -ne "# Existing Project") {
        throw "Installer should not overwrite the target project's README.md."
    }

    Write-Output "init.ps1 behavior OK"
}
finally {
    if (Test-Path $tmpRoot) {
        Remove-Item -Recurse -Force $tmpRoot
    }
}
