$ErrorActionPreference = 'SilentlyContinue'

# Consume stdin payload from Antigravity hook contract
try {
    $rawInput = [Console]::In.ReadToEnd()
    $payload = if ($rawInput) { $rawInput | ConvertFrom-Json } else { $null }
} catch {
    $payload = $null
}

# Only run on normal turn completion (avoid firing on errors/cancels)
if ($payload -and $payload.terminationReason -and $payload.terminationReason -ne 'NO_TOOL_CALL') {
    Write-Output '{}'
    exit 0
}

$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

# Opt-in guard per machine (stored in local .git/config, never pushed)
$autoPush = (git config --get ui-effects.autoPush 2>$null)
if ($autoPush -ne 'true') {
    Write-Output '{}'
    exit 0
}

# Fast exit if there are no changes in the library
$status = @(git status --porcelain -uall 2>$null)
if (-not $status -or $status.Count -eq 0) {
    Write-Output '{}'
    exit 0
}

$logFile = Join-Path $repoRoot '.git\auto-sync.log'
$timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'

try {
    # Build a descriptive Conventional Commit message based on changed effects
    $newEffects = @()
    foreach ($line in $status) {
        if ($line -match 'effects/([^/\s]+)\.md$') {
            $newEffects += $Matches[1]
        }
    }
    $newEffects = $newEffects | Select-Object -Unique

    if ($newEffects.Count -gt 0) {
        $summary = ($newEffects | Select-Object -First 3) -join ', '
        if ($newEffects.Count -gt 3) { $summary += " (+$($newEffects.Count - 3))" }
        $commitMsg = "feat(effects): auto-sync $summary"
    } else {
        $commitMsg = "chore(library): auto-sync ui-effects-library ($timestamp)"
    }

    git add -A *>$null
    $commitOut = git commit -m $commitMsg 2>&1
    $pushOut = git push origin main 2>&1

    "[$timestamp] $commitMsg`n$($commitOut -join "`n")`n$($pushOut -join "`n")`n---" | Out-File -FilePath $logFile -Append -Encoding UTF8
} catch {
    "[$timestamp] ERROR: $($_.Exception.Message)`n---" | Out-File -FilePath $logFile -Append -Encoding UTF8
}

# Always return valid empty JSON for Stop hook (fail-open, never blocks Antigravity)
Write-Output '{}'
exit 0
