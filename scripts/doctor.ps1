param(
    [string]$TargetPath = "."
)

$ErrorActionPreference = "Stop"

function Resolve-FullPath {
    param([string]$Path)

    if ([System.IO.Path]::IsPathRooted($Path)) {
        return [System.IO.Path]::GetFullPath($Path)
    }

    return [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $Path))
}

function Add-Issue {
    param(
        [System.Collections.Generic.List[object]]$List,
        [string]$Severity,
        [string]$Code,
        [string]$Path,
        [string]$Message
    )

    $List.Add([pscustomobject]@{
        Severity = $Severity
        Code = $Code
        Path = $Path
        Message = $Message
    }) | Out-Null
}

function Get-ObjectPropertyValue {
    param(
        [object]$Object,
        [string]$Name
    )

    if ($null -eq $Object -or $null -eq $Object.PSObject) {
        return $null
    }

    $property = $Object.PSObject.Properties |
        Where-Object { $_.Name -eq $Name } |
        Select-Object -First 1

    if ($null -eq $property) {
        return $null
    }

    return $property.Value
}

function Test-NonEmptyList {
    param([object]$Value)

    if ($null -eq $Value -or $Value -is [string]) {
        return $false
    }

    if ($Value -is [System.Collections.IEnumerable]) {
        return @($Value).Count -gt 0
    }

    return $false
}

function Test-ManifestSchema {
    param(
        [object]$Manifest,
        [System.Collections.Generic.List[object]]$Issues
    )

    if ($null -eq $Manifest -or $Manifest -isnot [pscustomobject]) {
        Add-Issue $Issues "ERROR" "INVALID_MANIFEST_SCHEMA" "ai/os.manifest.json" "Manifest must be a JSON object."
        return $false
    }

    $valid = $true

    foreach ($field in @("schemaVersion", "entry", "workflow", "activeTask", "riskLevels", "toolRegistry")) {
        $value = Get-ObjectPropertyValue $Manifest $field
        if ([string]::IsNullOrWhiteSpace([string]$value)) {
            Add-Issue $Issues "ERROR" "INVALID_MANIFEST_SCHEMA" "ai/os.manifest.json" "Manifest field '$field' is required."
            $valid = $false
        }
    }

    foreach ($field in @("requiredPaths", "riskLevelsExpected", "toolTrustLevelsExpected")) {
        $value = Get-ObjectPropertyValue $Manifest $field
        if (-not (Test-NonEmptyList $value)) {
            Add-Issue $Issues "ERROR" "INVALID_MANIFEST_SCHEMA" "ai/os.manifest.json" "Manifest field '$field' must be a non-empty list."
            $valid = $false
        }
    }

    $adapters = Get-ObjectPropertyValue $Manifest "adapters"
    if ($null -eq $adapters -or $adapters -isnot [pscustomobject] -or @($adapters.PSObject.Properties).Count -eq 0) {
        Add-Issue $Issues "ERROR" "INVALID_MANIFEST_SCHEMA" "ai/os.manifest.json" "Manifest field 'adapters' must declare at least one adapter."
        $valid = $false
    }

    return $valid
}

$target = Resolve-FullPath $TargetPath
$issues = [System.Collections.Generic.List[object]]::new()

if (-not (Test-Path -LiteralPath $target)) {
    Write-Output "AI OS doctor failed"
    Write-Output "[ERROR] TARGET_MISSING $target Target path does not exist."
    exit 1
}

$manifestPath = Join-Path $target "ai/os.manifest.json"
if (-not (Test-Path -LiteralPath $manifestPath)) {
    Add-Issue $issues "ERROR" "MISSING_MANIFEST" "ai/os.manifest.json" "Manifest file is required."
}

$manifest = $null
if (Test-Path -LiteralPath $manifestPath) {
    try {
        $manifest = Get-Content -Raw -LiteralPath $manifestPath | ConvertFrom-Json
    }
    catch {
        Add-Issue $issues "ERROR" "INVALID_MANIFEST_JSON" "ai/os.manifest.json" $_.Exception.Message
    }
}

$manifestSchemaValid = $false
if ($manifest) {
    $manifestSchemaValid = Test-ManifestSchema $manifest $issues
}

if ($manifest -and $manifestSchemaValid) {
    foreach ($requiredPath in $manifest.requiredPaths) {
        $fullPath = Join-Path $target $requiredPath
        if (-not (Test-Path -LiteralPath $fullPath)) {
            Add-Issue $issues "ERROR" "MISSING_REQUIRED_PATH" $requiredPath "Required AI OS path is missing."
        }
    }

    if ($manifest.adapters) {
        foreach ($adapter in $manifest.adapters.PSObject.Properties) {
            $adapterPath = [string]$adapter.Value
            if ([string]::IsNullOrWhiteSpace($adapterPath)) {
                Add-Issue $issues "ERROR" "MISSING_ADAPTER" "ai/os.manifest.json" "Adapter $($adapter.Name) does not declare a path."
                continue
            }

            $fullPath = Join-Path $target $adapterPath
            if (-not (Test-Path -LiteralPath $fullPath)) {
                Add-Issue $issues "ERROR" "MISSING_ADAPTER" $adapterPath "Declared adapter $($adapter.Name) is missing."
            }
        }
    }
    else {
        Add-Issue $issues "ERROR" "MISSING_ADAPTER" "ai/os.manifest.json" "Manifest does not declare adapters."
    }

    $entryPath = Join-Path $target $manifest.entry
    if ((Test-Path -LiteralPath $entryPath) -and ((Get-Content -Raw -LiteralPath $entryPath) -notmatch "AI Engineering OS")) {
        Add-Issue $issues "ERROR" "INVALID_ENTRY" $manifest.entry "Entry file does not identify AI Engineering OS."
    }

    $riskPath = Join-Path $target $manifest.riskLevels
    if (Test-Path -LiteralPath $riskPath) {
        $riskText = Get-Content -Raw -LiteralPath $riskPath
        foreach ($level in $manifest.riskLevelsExpected) {
            $levelPattern = "(?m)^\|\s*" + [regex]::Escape([string]$level) + "\s*\|"
            if ($riskText -notmatch $levelPattern) {
                Add-Issue $issues "ERROR" "MISSING_RISK_LEVEL" $manifest.riskLevels "Missing risk level $level."
            }
        }
    }

    $toolRegistryPath = Join-Path $target $manifest.toolRegistry
    if (Test-Path -LiteralPath $toolRegistryPath) {
        $toolRegistryText = Get-Content -Raw -LiteralPath $toolRegistryPath
        foreach ($level in $manifest.toolTrustLevelsExpected) {
            $levelPattern = "(?m)^\|\s*" + [regex]::Escape([string]$level) + "\s*\|"
            if ($toolRegistryText -notmatch $levelPattern) {
                Add-Issue $issues "ERROR" "MISSING_TOOL_TRUST_LEVEL" $manifest.toolRegistry "Missing tool trust level $level."
            }
        }
    }
}

$secretLikeFiles = Get-ChildItem -LiteralPath $target -Force -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match "^\.env($|\.)" -and $_.Name -ne ".env.example" }

foreach ($file in $secretLikeFiles) {
    Add-Issue $issues "WARN" "SECRET_LIKE_FILE" $file.Name "Local environment files should not be committed."
}

$errors = @($issues | Where-Object { $_.Severity -eq "ERROR" })

if ($issues.Count -gt 0) {
    foreach ($issue in $issues) {
        Write-Output ("[{0}] {1} {2} {3}" -f $issue.Severity, $issue.Code, $issue.Path, $issue.Message)
    }
}

if ($errors.Count -gt 0) {
    Write-Output "AI OS doctor failed"
    exit 1
}

Write-Output "AI OS doctor OK"
exit 0
