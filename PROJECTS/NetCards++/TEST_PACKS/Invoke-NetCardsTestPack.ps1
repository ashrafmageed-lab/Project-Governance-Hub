[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("PACK-QUICK", "PACK-ANDROID", "PACK-BACKEND", "PACK-DATABASE", "PACK-CONTRACT", "PACK-CRITICAL", "PACK-RELEASE")]
    [string]$PackId,

    [Parameter(Mandatory = $true)]
    [ValidatePattern("^[0-9a-fA-F]{40}$")]
    [string]$ExpectedGovernanceSha,

    [string]$AndroidRepoPath = "",
    [string]$BackendRepoPath = "",
    [string]$EvidenceRoot = ""
)

$ErrorActionPreference = "Stop"
$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$governanceRoot = (Resolve-Path (Join-Path $scriptRoot "..\..\..")).Path
$manifestPath = Join-Path $scriptRoot "netcards-test-packs.json"
if (-not (Test-Path -LiteralPath $manifestPath)) { throw "Pack manifest not found: $manifestPath" }
$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json

# Fail closed: APR-0012 explicitly excludes all test/build/CI/runtime execution.
# Only a separately recorded owner authorization may set testsAuthorized=true
# and authorizationStatus=APPROVED in the canonical manifest.
$testsAuthorized = $false
if ($null -ne $manifest.executionPolicy -and
    $manifest.executionPolicy.testsAuthorized -eq $true -and
    $manifest.executionPolicy.authorizationStatus -eq "APPROVED") {
    $testsAuthorized = $true
}
if (-not $testsAuthorized) {
    $authorizationRef = [string]$manifest.executionPolicy.authorizationReference
    throw "Test execution is not authorized by the owner (reference: $authorizationRef). No test/build commands were run."
}
$pack = @($manifest.packs | Where-Object { $_.id -eq $PackId }) | Select-Object -First 1
if ($null -eq $pack) { throw "Unknown pack: $PackId" }

$governanceExpectedBranch = [string]$manifest.governance.branch
$governanceExpectedRepository = [string]$manifest.governance.repository
if ([string]::IsNullOrWhiteSpace($governanceExpectedBranch) -or [string]::IsNullOrWhiteSpace($governanceExpectedRepository)) {
    throw "Manifest governance branch/remote identity is missing."
}
if ([string]::IsNullOrWhiteSpace($EvidenceRoot)) {
    if ([string]::IsNullOrWhiteSpace($env:LOCALAPPDATA)) { throw "LOCALAPPDATA is unavailable; provide -EvidenceRoot outside all repositories." }
    $EvidenceRoot = Join-Path $env:LOCALAPPDATA "NetCardsPP\TestEvidence"
}
$EvidenceRoot = [System.IO.Path]::GetFullPath($EvidenceRoot)
New-Item -ItemType Directory -Path $EvidenceRoot -Force | Out-Null

$repoPaths = @{ governance = $governanceRoot; android = $AndroidRepoPath; backend = $BackendRepoPath }
$repoMeta = @{ android = $manifest.auditedHeads.android; backend = $manifest.auditedHeads.backend }
$results = New-Object System.Collections.Generic.List[object]
$preflightErrors = New-Object System.Collections.Generic.List[string]
$securityFindings = New-Object System.Collections.Generic.List[string]

function Get-GitValue([string]$RepoPath, [string[]]$GitArgs) {
    $value = & git -C $RepoPath @GitArgs 2>&1
    if ($LASTEXITCODE -ne 0) { throw "git $($GitArgs -join ' ') failed in $RepoPath : $value" }
    return (($value | Out-String).Trim())
}
function Add-PreflightError([string]$Message) {
    $preflightErrors.Add($Message)
    Write-Warning $Message
}
function Assert-GovernanceIdentity {
    $branchNow = Get-GitValue $governanceRoot @("branch", "--show-current")
    $shaNow = Get-GitValue $governanceRoot @("rev-parse", "HEAD")
    $dirtyNow = Get-GitValue $governanceRoot @("status", "--porcelain")
    $remoteNow = Get-GitValue $governanceRoot @("remote", "get-url", "origin")
    $remoteMatch = [regex]::Match($remoteNow.Trim(), "(?i)(?:github\.com[:/])([^/]+/[^/]+?)(?:\.git)?$")
    if (-not $remoteMatch.Success) { throw "Could not normalize Governance origin URL." }
    if ($branchNow -ne $governanceExpectedBranch) { throw "Governance branch changed: $branchNow" }
    if ($shaNow -ne $ExpectedGovernanceSha) { throw "Governance SHA changed/mismatch: $shaNow" }
    if ($remoteMatch.Groups[1].Value -ne $governanceExpectedRepository) { throw "Governance origin repository mismatch." }
    if (-not [string]::IsNullOrWhiteSpace($dirtyNow)) { throw "Governance working tree is not clean." }
}
function Assert-ApplicationIdentity([string]$RepoKey) {
    $pathNow = $repoPaths[$RepoKey]
    $expected = $repoMeta[$RepoKey]
    $branchNow = Get-GitValue $pathNow @("branch", "--show-current")
    $shaNow = Get-GitValue $pathNow @("rev-parse", "HEAD")
    $dirtyNow = Get-GitValue $pathNow @("status", "--porcelain")
    if ($branchNow -ne $expected.branch) { throw "$RepoKey branch changed/mismatch: $branchNow" }
    if ($shaNow -ne $expected.commit) { throw "$RepoKey SHA changed/mismatch: $shaNow" }
    if (-not [string]::IsNullOrWhiteSpace($dirtyNow)) { throw "$RepoKey working tree is not clean." }
}
function Test-PathInside([string]$Candidate, [string]$Root) {
    $candidateFull = [System.IO.Path]::GetFullPath($Candidate).TrimEnd("\") + "\"
    $rootFull = [System.IO.Path]::GetFullPath($Root).TrimEnd("\") + "\"
    return $candidateFull.StartsWith($rootFull, [System.StringComparison]::OrdinalIgnoreCase)
}
function Scan-EvidenceForSecrets([string]$Directory) {
    $patterns = @(
        @{ name = "Bearer token"; regex = "(?i)Bearer\s+[A-Za-z0-9._~+/-]{12,}" },
        @{ name = "WhatsApp access token"; regex = "(?i)EA[A-Z0-9]{20,}" },
        @{ name = "credential assignment"; regex = "(?i)(access[_-]?token|api[_-]?key|password|card[_-]?password|pin)\s*[:=]\s*[^\s,;]{4,}" }
    )
    foreach ($file in @(Get-ChildItem -LiteralPath $Directory -File -Recurse)) {
        if ($file.Name -eq "SECURITY_REVIEW.txt") { continue }
        $lineNo = 0
        foreach ($line in Get-Content -LiteralPath $file.FullName) {
            $lineNo++
            foreach ($pattern in $patterns) {
                if ($line -match $pattern.regex) {
                    $relative = $file.FullName.Substring($Directory.Length).TrimStart("\")
                    $securityFindings.Add("$relative : line $lineNo : possible $($pattern.name) (value withheld)")
                }
            }
        }
    }
}

try { Assert-GovernanceIdentity } catch { Add-PreflightError "Governance preflight: $($_.Exception.Message)" }
foreach ($repoKey in @($pack.repositories)) {
    $pathNow = $repoPaths[$repoKey]
    if ([string]::IsNullOrWhiteSpace($pathNow) -or -not (Test-Path -LiteralPath $pathNow)) {
        Add-PreflightError "$repoKey repository path is missing or invalid."
        continue
    }
    try { Assert-ApplicationIdentity $repoKey } catch { Add-PreflightError "$repoKey preflight: $($_.Exception.Message)" }
}
foreach ($root in @($governanceRoot, $AndroidRepoPath, $BackendRepoPath)) {
    if (-not [string]::IsNullOrWhiteSpace($root) -and (Test-Path -LiteralPath $root) -and (Test-PathInside $EvidenceRoot $root)) {
        Add-PreflightError "EvidenceRoot must be outside every repository; rejected path: $EvidenceRoot"
    }
}
if ($preflightErrors.Count -gt 0) { throw ("Preflight failed; no test commands were run. " + ($preflightErrors -join " | ")) }

$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$runDir = Join-Path $EvidenceRoot "$PackId-$stamp"
New-Item -ItemType Directory -Path $runDir -Force | Out-Null
$environment = [ordered]@{
    powershell = $PSVersionTable.PSVersion.ToString()
    os = [Environment]::OSVersion.VersionString
    git = "NOT FOUND"; node = "NOT FOUND"; npm = "NOT FOUND"; python = "NOT FOUND"; java = "NOT FOUND"
}
try { $environment.git = ((& git --version 2>&1 | Out-String).Trim()) } catch { }
foreach ($toolName in @("node", "npm", "py", "python3", "python", "java")) {
    $tool = Get-Command $toolName -ErrorAction SilentlyContinue
    if ($null -ne $tool) {
        try {
            $versionText = (& $tool.Source --version 2>&1 | Out-String).Trim()
            if ($toolName -in @("python3", "python", "py")) { $environment.python = "$toolName $versionText" }
            elseif ($toolName -eq "java") { $environment.java = $versionText }
            else { $environment[$toolName] = $versionText }
        } catch { }
    }
}
$summary = [ordered]@{
    project = $manifest.project; packId = $PackId; startedAt = (Get-Date).ToString("o")
    governance = [ordered]@{ branch = $governanceExpectedBranch; commit = $ExpectedGovernanceSha; repository = $governanceExpectedRepository }
    environment = $environment; manifestPath = $manifestPath
    githubActions = "NOT USED / PROHIBITED"; circleCi = "NOT USED / NOT AUTHORIZED"
    realWhatsAppSends = "NOT PERFORMED"; productionDeployment = "NOT PERFORMED"
    preflightErrors = @(); repositories = @(); commands = @()
    packStatus = "BLOCKED"; individualTestIdStatus = "NOT_INDIVIDUALLY_CLASSIFIED"
    testIdPatterns = @($pack.testIdPatterns); excludedTestIds = @($pack.excludedTestIds)
    manualGates = @($pack.manualGates); evidenceDirectory = $runDir
}
foreach ($repoKey in @($pack.repositories)) {
    $pathNow = $repoPaths[$repoKey]
    $summary.repositories += [ordered]@{
        key = $repoKey; path = (Resolve-Path -LiteralPath $pathNow).Path
        branch = Get-GitValue $pathNow @("branch", "--show-current")
        commit = Get-GitValue $pathNow @("rev-parse", "HEAD")
        clean = [string]::IsNullOrWhiteSpace((Get-GitValue $pathNow @("status", "--porcelain")))
    }
}
if (@($pack.commands).Count -eq 0) {
    $summary.packStatus = "BLOCKED"
    $summary.finishedAt = (Get-Date).ToString("o")
    $summary | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $runDir "summary.json") -Encoding UTF8
    "Pack $PackId is a manual gate; no commands executed." | Set-Content -LiteralPath (Join-Path $runDir "SUMMARY.txt") -Encoding UTF8
    exit 2
}

$failed = $false
$blocked = $false
$commandIndex = 0
foreach ($command in @($pack.commands)) {
    $commandIndex++
    $repoKey = [string]$command.repository
    $repoPath = $repoPaths[$repoKey]
    $workingDirectory = $repoPath
    if (-not [string]::IsNullOrWhiteSpace([string]$command.workingDirectory)) { $workingDirectory = Join-Path $repoPath ([string]$command.workingDirectory) }
    $logPath = Join-Path $runDir ("{0:D2}-{1}.log" -f $commandIndex, $command.kind)
    $display = ""; $exitCode = 2; $commandStatus = "BLOCKED"
    if ($failed -or $blocked) {
        $commandStatus = "SKIPPED"; $display = "Skipped after earlier failure/block."
    } else {
        try {
            Assert-GovernanceIdentity
            Assert-ApplicationIdentity $repoKey
            if (-not (Test-Path -LiteralPath $workingDirectory)) { throw "Working directory not found: $workingDirectory" }
            Push-Location $workingDirectory
            try {
                switch ([string]$command.kind) {
                    "npm" {
                        $npm = Get-Command "npm" -ErrorAction Stop
                        $argsList = @($command.args); $display = "npm $($argsList -join ' ')"
                        & $npm.Source @argsList 2>&1 | Tee-Object -FilePath $logPath | Out-Host
                        $exitCode = $LASTEXITCODE
                    }
                    "python" {
                        $relativeScript = [string]$command.path
                        if (-not (Test-Path -LiteralPath $relativeScript)) { throw "Python script not found: $relativeScript" }
                        $py = Get-Command "py" -ErrorAction SilentlyContinue
                        $python3 = Get-Command "python3" -ErrorAction SilentlyContinue
                        $python = Get-Command "python" -ErrorAction SilentlyContinue
                        if ($null -ne $py) { $display = "py -3 $relativeScript"; & $py.Source -3 $relativeScript 2>&1 | Tee-Object -FilePath $logPath | Out-Host }
                        elseif ($null -ne $python3) { $display = "python3 $relativeScript"; & $python3.Source $relativeScript 2>&1 | Tee-Object -FilePath $logPath | Out-Host }
                        elseif ($null -ne $python) { $display = "python $relativeScript"; & $python.Source $relativeScript 2>&1 | Tee-Object -FilePath $logPath | Out-Host }
                        else { throw "No Python interpreter found." }
                        $exitCode = $LASTEXITCODE
                    }
                    "android-helper" {
                        $relativeScript = [string]$command.path
                        if (-not (Test-Path -LiteralPath $relativeScript)) { throw "Android helper not found: $relativeScript" }
                        $powershell = Get-Command "powershell.exe" -ErrorAction SilentlyContinue
                        if ($null -eq $powershell) { $powershell = Get-Command "pwsh" -ErrorAction Stop }
                        $helperEvidence = Join-Path $runDir "android-helper"
                        New-Item -ItemType Directory -Path $helperEvidence -Force | Out-Null
                        $helperArguments = @("-ExecutionPolicy", "Bypass", "-File", $relativeScript, "-EvidenceRoot", $helperEvidence)
                        $display = "$($powershell.Source) $($helperArguments -join ' ')"
                        & $powershell.Source @helperArguments 2>&1 | Tee-Object -FilePath $logPath | Out-Host
                        $exitCode = $LASTEXITCODE
                    }
                    default { throw "Unsupported command kind: $($command.kind)" }
                }
            } finally { Pop-Location }
            if ($exitCode -eq 0) { $commandStatus = "PASS" } else { $commandStatus = "FAIL"; $failed = $true }
        } catch {
            $display = if ($display) { $display } else { [string]$command.kind }
            ($_ | Out-String) | Set-Content -LiteralPath $logPath -Encoding UTF8
            $commandStatus = "BLOCKED"; $exitCode = 2; $blocked = $true
        }
    }
    $results.Add([ordered]@{ index = $commandIndex; repository = $repoKey; command = $display; status = $commandStatus; exitCode = $exitCode; log = (Split-Path -Leaf $logPath) })
    try {
        Assert-GovernanceIdentity
        Assert-ApplicationIdentity $repoKey
    } catch {
        $blocked = $true
        $results.Add([ordered]@{ index = $commandIndex; repository = $repoKey; command = "post-command identity verification"; status = "BLOCKED"; exitCode = 2; log = "" })
    }
}
Scan-EvidenceForSecrets $runDir
if ($securityFindings.Count -gt 0) {
    $securityFindings | Set-Content -LiteralPath (Join-Path $runDir "SECURITY_REVIEW.txt") -Encoding UTF8
    $blocked = $true
}
$summary.commands = @($results)
$summary.securityReview = if ($securityFindings.Count -gt 0) { "REVIEW_REQUIRED_POTENTIAL_SECRET_MATCHES" } else { "NO_PATTERN_MATCHES_DETECTED_NOT_A_SECURITY_CERTIFICATION" }
if ($blocked) { $summary.packStatus = "BLOCKED" }
elseif ($failed) { $summary.packStatus = "FAIL" }
elseif (@($pack.manualGates).Count -gt 0 -or @($pack.excludedTestIds).Count -gt 0) { $summary.packStatus = "PASS_WITH_MANUAL_GATES_OPEN" }
else { $summary.packStatus = "PASS" }
$summary.finishedAt = (Get-Date).ToString("o")
$summary | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $runDir "summary.json") -Encoding UTF8
$summaryLines = New-Object System.Collections.Generic.List[string]
$summaryLines.Add("Project: $($manifest.project)"); $summaryLines.Add("Pack: $PackId")
$summaryLines.Add("Pack status: $($summary.packStatus)")
$summaryLines.Add("Individual Test ID status: NOT_INDIVIDUALLY_CLASSIFIED")
$summaryLines.Add("Governance: $governanceExpectedBranch @ $ExpectedGovernanceSha")
$summaryLines.Add("Started: $($summary.startedAt)"); $summaryLines.Add("Finished: $($summary.finishedAt)")
$summaryLines.Add("Security review: $($summary.securityReview)")
$summaryLines.Add("GitHub Actions: NOT USED"); $summaryLines.Add("CircleCI: NOT USED")
foreach ($entry in $summary.repositories) { $summaryLines.Add("Repository $($entry.key): $($entry.branch) @ $($entry.commit) | clean=$($entry.clean)") }
foreach ($entry in $results) { $summaryLines.Add("[$($entry.status)] $($entry.repository): $($entry.command) (exit $($entry.exitCode))") }
foreach ($gate in @($pack.manualGates)) { $summaryLines.Add("MANUAL GATE: $gate") }
$summaryLines.Add("Evidence directory: $runDir")
$summaryLines | Set-Content -LiteralPath (Join-Path $runDir "SUMMARY.txt") -Encoding UTF8
Write-Host "Pack status: $($summary.packStatus)"
Write-Host "Evidence: $runDir"
if ($summary.packStatus -eq "BLOCKED") { exit 2 }
if ($summary.packStatus -eq "FAIL") { exit 1 }
if ($summary.packStatus -eq "PASS_WITH_MANUAL_GATES_OPEN") { exit 3 }
exit 0
