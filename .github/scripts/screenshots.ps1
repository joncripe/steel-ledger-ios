param([string]$Ref)

$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    if (-not $Ref) {
        $Ref = git rev-parse HEAD
        if (-not (git branch --remotes --contains $Ref)) {
            throw 'Push this commit first. GitHub can only build what it has.'
        }
    }

    $started = gh workflow run screenshots.yml --raw-field "ref=$Ref"
    if ("$started" -notmatch '/runs/(\d+)') { throw 'The run did not start.' }
    $run = $Matches[1]
    Write-Host "Started run $run. It takes 15 to 20 minutes."
    gh run watch $run --interval 30 | Out-Null

    $conclusion = gh run view $run --json conclusion --jq .conclusion
    if (-not $conclusion) { throw "Lost track of the run. Check it with: gh run view $run" }

    $results = Join-Path (git rev-parse --show-toplevel) "screenshots/$run"
    gh run download $run --dir $results
    if ($LASTEXITCODE) { throw "Run finished: $conclusion, but nothing was downloaded. See: gh run view $run --log-failed" }
    Get-ChildItem $results -Recurse -File | ForEach-Object { $_.FullName }
    Write-Host "Run finished: $conclusion"
    if ($conclusion -ne 'success') {
        Select-String -Path "$results/*/build.log" -Pattern 'error:' | ForEach-Object { $_.Line }
        exit 1
    }
}
finally {
    Pop-Location
}
