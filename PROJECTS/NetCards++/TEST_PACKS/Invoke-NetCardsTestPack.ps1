[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("PACK-QUICK", "PACK-ANDROID", "PACK-BACKEND", "PACK-DATABASE", "PACK-CONTRACT", "PACK-CRITICAL", "PACK-RELEASE")]
    [string]$PackId,

    [string]$AndroidRepoPath = "",
    [string]$BackendRepoPath = "",
    [string]$EvidenceRoot = ""
)

$ErrorActionPreference = "Stop"
$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$manifestPath = Join-Path $scriptRoot "netcards-test-packs.json"
if (-not (Test-Path -LiteralPath $manifestPath)) {
    throw "Pack manifest not found: $manifestPath"
}
$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
$pack = @($manifest.packs | Where-Object { $_.id -eq $PackId }) | Select-Object -First 1
if ($null -eq $pack) { throw "Unknown pack: $PackId" }

if ([string]::IsNullOrWhiteSpace($EvidenceRoot)) {
    $EvidenceRoot = Join-Path $scriptRoot "evidence"
}
New-Item -ItemType Directory -Path $EvidenceRoot -Force | Out-Null
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$runDir = Join-Path $EvidenceRoot "$PackId-$stamp"
New-Item -ItemType Directory -Path $runDir -Force | Out-Null

$results = New-Object System.Collections.Generic.List[object]
$preflightErrors = New-Object System.Collections.Generic.List[string]
$repoPaths = @{
    android = $AndroidRepoPath
    backend = $BackendRepoPath
}
$repoMeta = @{
    android = $manifest.auditedHeads.android
    backend = $manifest.auditedHeads.backend
}

function Add-PreflightError([string]$Message) {
    $preflightErrors.Add($Message)
    Write-Warning $Message
}

function Get-GitValue([string]$RepoPath, [string[]]$GitArgs) {
    $value = & git -C $RepoPath @GitArgs 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "git $($GitArgs -join ' ') failed in $RepoPath : $value"
    }
    return (($value | Out-String).Trim())
}

# This runner never fetches, checks out, resets, cleans, commits, or pushes.
# The owner must prepare each checkout. The runner only verifies it.
foreach ($repoKey in @($pack.repositories)) {
    $path = $repoPaths[$repoKey]
    if ([string]::IsNullOrWhiteSpace($path) -or -not (Test-Path -LiteralPath $path)) {
        Add-PreflightError "$repoKey repository path is missing or invalid."
        continue
    }
    try {
        $expected = $repoMeta[$repoKey]
        $actualBranch = Get-GitValue $path @("branch", "--show-current")
        $actualSha = Get-GitValue $path @("rev-parse", "HEAD")
        $dirty = Get-GitValue $path @("status", "--porcelain")
        if ($actualBranch -ne $expected.branch) {
            Add-PreflightError "$repoKey branch mismatch. Expected '$($expected.branch)', found '$actualBranch'."
        }
        if ($actualSha -ne $expected.commit) {
            Add-PreflightError "$repoKey SHA mismatch. Expected '$($expected.commit)', found '$actualSha'."
        }
        if (-not [string]::IsNullOrWhiteSpace($dirty)) {
            Add-PreflightError "$repoKey working tree is not clean; refusing to run."
        }
    } catch {
        Add-PreflightError "$repoKey git preflight failed: $($_.Exception.Message)"
    }
}

$environment = [ordered]@{
    powershell = $PSVersionTable.PSVersion.ToString()
    os = [Environment]::OSVersion.VersionString
    git = "NOT FOUND"
    node = "NOT FOUND"
    npm = "NOT FOUND"
    python = "NOT FOUND"
    java = "NOT FOUND"
}
try { $environment.git = ((& git --version 2>&1 | Out-String).Trim()) } catch { }
foreach ($toolName in @("node", "npm", "py", "python3", "python", "java")) {
    $tool = Get-Command $toolName -ErrorAction SilentlyContinue
    if ($null -ne $tool) {
        try {
            if ($toolName -eq "py") {
                $versionText = (& $tool.Source --version 2>&1 | Out-String).Trim()
            } else {
                $versionText = (& $tool.Source --version 2>&1 | Out-String).Trim()
            }
            if ($toolName -in @("python3", "python", "py")) { $environment.python = "$toolName $versionText" }
            elseif ($toolName -eq "java") { $environment.java = $versionText }
            else { $environment[$toolName] = $versionText }
        } catch { }
    }
}

$summary = [ordered]@{
    project = $manifest.project
    packId = $PackId
    startedAt = (Get-Date).ToString("o")
    environment = $environment
    manifestPath = $manifestPath
    githubActions = "NOT USED / PROHIBITED"
    circleCi = "NOT USED / NOT AUTHORIZED"
    realWhatsAppSends = "NOT PERFORMED"
    productionDeployment = "NOT PERFORMED"
    preflightErrors = @($preflightErrors)
    repositories = @()
    commands = @()
    packStatus = "BLOCKED"
    individualTestIdStatus = "NOT_INDIVIDUALLY_CLASSIFIED"
    testIdPatterns = @($pack.testIdPatterns)
    excludedTestIds = @($pack.excludedTestIds)
    manualGates = @($pack.manualGates)
    evidenceDirectory = $runDir
}

foreach ($repoKey in @($pack.repositories)) {
    if ($repoPaths[$repoKey] -and (Test-Path -LiteralPath $repoPaths[$repoKey])) {
        try {
            $summary.repositories += [ordered]@{
                key = $repoKey
                path = (Resolve-Path -LiteralPath $repoPaths[$repoKey]).Path
                branch = Get-GitValue $repoPaths[$repoKey] @("branch", "--show-current")
                commit = Get-GitValue $repoPaths[$repoKey] @("rev-parse", "HEAD")
                clean = [string]::IsNullOrWhiteSpace((Get-GitValue $repoPaths[$repoKey] @("status", "--porcelain")))
            }
        } catch { }
    }
}

if ($preflightErrors.Count -gt 0) {
    $summary.packStatus = "BLOCKED"
    $summary.finishedAt = (Get-Date).ToString("o")
    $summary | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $runDir "summary.json") -Encoding UTF8
    @("Pack: $PackId", "Status: BLOCKED", "Reason: preflight failed", "Evidence: $runDir") |
        Set-Content -LiteralPath (Join-Path $runDir "SUMMARY.txt") -Encoding UTF8
    Write-Host "BLOCKED. No commands were run. Evidence: $runDir"
    exit 2
}

if (@($pack.commands).Count -eq 0) {
    $summary.packStatus = "BLOCKED"
    $summary.finishedAt = (Get-Date).ToString("o")
    $summary | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $runDir "summary.json") -Encoding UTF8
    @("Pack: $PackId", "Status: BLOCKED", "Reason: manual acceptance gates; no executable commands", "Evidence: $runDir") |
        Set-Content -LiteralPath (Join-Path $runDir "SUMMARY.txt") -Encoding UTF8
    Write-Host "BLOCKED by manual acceptance gates. No commands were run. Evidence: $runDir"
    exit 2
}

$failed = $false
$commandIndex = 0
foreach ($command in @($pack.commands)) {
    $commandIndex++
    $repoKey = [string]$command.repository
    $repoPath = $repoPaths[$repoKey]
    $workingDirectory = $repoPath
    if (-not [string]::IsNullOrWhiteSpace([string]$command.workingDirectory)) {
        $workingDirectory = Join-Path $repoPath ([string]$command.workingDirectory)
    }
    $logPath = Join-Path $runDir ("{0:D2}-{1}.log" -f $commandIndex, $command.kind)
    $display = ""
    $exitCode = 1
    $commandStatus = "BLOCKED"

    if ($failed) {
        $commandStatus = "SKIPPED"
        $display = "Skipped because an earlier command failed."
    } else {
        if (-not (Test-Path -LiteralPath $workingDirectory)) {
            $commandStatus = "BLOCKED"
            $display = "Working directory not found: $workingDirectory"
            $exitCode = 2
            $failed = $true
            $display | Set-Content -LiteralPath $logPath -Encoding UTF8
        } else {
        Push-Location $workingDirectory
        try {
            switch ([string]$command.kind) {
                "npm" {
                    $npm = Get-Command "npm" -ErrorAction Stop
                    $argsList = @($command.args)
                    $display = "npm $($argsList -join ' ')"
                    & $npm.Source @argsList 2>&1 | Tee-Object -FilePath $logPath | Out-Host
                    $exitCode = $LASTEXITCODE
                }
                "python" {
                    $relativeScript = [string]$command.path
                    if (-not (Test-Path -LiteralPath $relativeScript)) {
                        throw "Python script not found: $relativeScript"
                    }
                    $py = Get-Command "py" -ErrorAction SilentlyContinue
                    $python3 = Get-Command "python3" -ErrorAction SilentlyContinue
                    $python = Get-Command "python" -ErrorAction SilentlyContinue
                    if ($null -ne $py) {
                        $display = "py -3 $relativeScript"
                        & $py.Source -3 $relativeScript 2>&1 | Tee-Object -FilePath $logPath | Out-Host
                    } elseif ($null -ne $python3) {
                        $display = "python3 $relativeScript"
                        & $python3.Source $relativeScript 2>&1 | Tee-Object -FilePath $logPath | Out-Host
                    } elseif ($null -ne $python) {
                        $display = "python $relativeScript"
                        & $python.Source $relativeScript 2>&1 | Tee-Object -FilePath $logPath | Out-Host
                    } else {
                        throw "No Python interpreter found (py, python3, or python)."
                    }
                    $exitCode = $LASTEXITCODE
                }
                "android-helper" {
                    $relativeScript = [string]$command.path
                    if (-not (Test-Path -LiteralPath $relativeScript)) {
                        throw "Android verification helper not found: $relativeScript"
                    }
                    $powershell = Get-Command "powershell.exe" -ErrorAction SilentlyContinue
                    if ($null -eq $powershell) { $powershell = Get-Command "pwsh" -ErrorAction Stop }
                    $display = "$($powershell.Source) -ExecutionPolicy Bypass -File $relativeScript"
                    & $powershell.Source -ExecutionPolicy Bypass -File $relativeScript 2>&1 | Tee-Object -FilePath $logPath | Out-Host
                    $exitCode = $LASTEXITCODE
                }
                default { throw "Unsupported command kind: $($command.kind)" }
            }
            if ($exitCode -eq 0) { $commandStatus = "PASS" } else { $commandStatus = "FAIL"; $failed = $true }
        } catch {
            $display = if ($display) { $display } else { [string]$command.kind }
            $_ | Out-String | Set-Content -LiteralPath $logPath -Encoding UTF8
            $commandStatus = "BLOCKED"
            $exitCode = 2
            $failed = $true
        } finally {
            Pop-Location
        }
        }
    }

    $results.Add([ordered]@{
        index = $commandIndex
        repository = $repoKey
        command = $display
        status = $commandStatus
        exitCode = $exitCode
        log = (Split-Path -Leaf $logPath)
    })
}

$summary.commands = @($results)
if ($failed) {
    $hasCommandFailure = @($results | Where-Object { $_.status -eq "FAIL" }).Count -gt 0
    if ($hasCommandFailure) { $summary.packStatus = "FAIL" } else { $summary.packStatus = "BLOCKED" }
} elseif (@($pack.manualGates).Count -gt 0 -or @($pack.excludedTestIds).Count -gt 0) {
    $summary.packStatus = "PASS_WITH_MANUAL_GATES_OPEN"
} else {
    $summary.packStatus = "PASS"
}
$summary.finishedAt = (Get-Date).ToString("o")
$summary | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $runDir "summary.json") -Encoding UTF8

$summaryLines = New-Object System.Collections.Generic.List[string]
$summaryLines.Add("Project: $($manifest.project)")
$summaryLines.Add("Pack: $PackId")
$summaryLines.Add("Pack status: $($summary.packStatus)")
$summaryLines.Add("Individual Test ID status: NOT_INDIVIDUALLY_CLASSIFIED")
$summaryLines.Add("Started: $($summary.startedAt)")
$summaryLines.Add("Finished: $($summary.finishedAt)")
$summaryLines.Add("GitHub Actions: NOT USED")
$summaryLines.Add("CircleCI: NOT USED")
foreach ($entry in $summary.repositories) {
    $summaryLines.Add("Repository $($entry.key): $($entry.branch) @ $($entry.commit) | clean=$($entry.clean)")
}
foreach ($entry in $results) {
    $summaryLines.Add("[$($entry.status)] $($entry.repository): $($entry.command) (exit $($entry.exitCode))")
}
foreach ($gate in @($pack.manualGates)) { $summaryLines.Add("MANUAL GATE: $gate") }
$summaryLines.Add("Evidence directory: $runDir")
$summaryLines | Set-Content -LiteralPath (Join-Path $runDir "SUMMARY.txt") -Encoding UTF8

Write-Host "Pack status: $($summary.packStatus)"
Write-Host "Evidence: $runDir"
if ($summary.packStatus -eq "BLOCKED") { exit 2 }
if ($summary.packStatus -eq "FAIL") { exit 1 }
if ($summary.packStatus -eq "PASS_WITH_MANUAL_GATES_OPEN") { exit 3 }
exit 0
