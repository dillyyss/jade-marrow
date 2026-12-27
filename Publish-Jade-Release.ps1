[CmdletBinding()]
param([string]$Repository = 'dillyyss/jade-marrow', [switch]$CreateDraft, [switch]$IncludeWindowsClot, [string]$Sdk = "$env:LOCALAPPDATA\marrow\sdk")
$ErrorActionPreference = 'Stop'
if (!$CreateDraft) { throw 'Explicitly supply -CreateDraft to upload a draft prerelease. Nothing is published without it.' }
foreach ($cmd in @('git','gh','marrow')) { if (!(Get-Command $cmd -ErrorAction SilentlyContinue)) { throw "$cmd is not on PATH." } }
$root = $PSScriptRoot
$out = Join-Path $root 'registry-prep-0.0.38'
$receiptPath = Join-Path $out 'pack-receipt.json'
if (!(Test-Path $receiptPath)) { throw 'Run Prepare-Jade-Registry.ps1 first (tests and release compilation).' }
Push-Location $root
try {
    $status = & git status --porcelain
    if ($LASTEXITCODE -ne 0 -or @($status).Count -ne 0) { throw 'Commit all source changes first. Generated build/release-prep directories must remain ignored.' }
    $sha = (& git rev-parse HEAD).Trim()
    if ($LASTEXITCODE -ne 0 -or $sha -notmatch '^[0-9a-f]{40}$') { throw 'Cannot identify source commit.' }
    $remote = & gh repo view $Repository --json nameWithOwner,isPrivate,defaultBranchRef | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or $remote.isPrivate -or $remote.nameWithOwner -ne $Repository) { throw 'Expected the public community repository; create and push it first.' }
    $remoteSha = (& gh api "repos/$Repository/commits/$sha" --jq '.sha').Trim()
    if ($LASTEXITCODE -ne 0 -or $remoteSha -ne $sha) { throw 'Push the exact source commit before creating the draft.' }
    if ($IncludeWindowsClot -and ($env:OS -ne 'Windows_NT' -or [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString() -ne 'X64' -or [System.Runtime.InteropServices.RuntimeInformation]::ProcessArchitecture.ToString() -ne 'X64')) { throw 'Windows clot attachment requires Windows x86-64 and a native x86-64 PowerShell process.' }
    # Repack committed source to an independent directory; verify BLAKE3 against the prepared receipt.
    $checkDir = Join-Path $out ('verify-' + [Guid]::NewGuid().ToString('N'))
    try {
        . (Join-Path $root 'Registry-Source.ps1')
        $staged = New-JadeRegistrySource $checkDir
        $raw = & marrow pack $staged -o $checkDir --json
        if ($LASTEXITCODE -ne 0) { throw 'Repack failed.' }
        $actual = ($raw -join "`n") | ConvertFrom-Json
        $saved = Get-Content -LiteralPath $receiptPath -Raw | ConvertFrom-Json
        $files = @()
        foreach ($layer in $actual.layers) {
            $old = @($saved.layers | Where-Object {$_.kind -eq $layer.kind})
            if ($old.Count -ne 1 -or $old[0].blake3 -ne $layer.blake3 -or $old[0].file -ne $layer.file) { throw 'Source changed since successful test/build/pack. Re-prepare release.' }
            $files += (Join-Path $checkDir $layer.file)
        }
        if ($files.Count -ne 2) { throw 'Expected code and assets.' }
        # Re-run test/fuse/inspect on the exact source to be released, even for source-only drafts.
        & (Join-Path $root 'Build-Jade.ps1') -Sdk $Sdk
        $afterBuildStatus = & git status --porcelain
        if ($LASTEXITCODE -ne 0 -or @($afterBuildStatus).Count -ne 0) { throw 'Source changed during build; refusing to upload.' }
        if ($IncludeWindowsClot) {
            $localClot = Join-Path $root 'build\Jade-Marrow-0.0.38-MC26.4.1.clot'
            $binaryName = 'Jade-Marrow-0.0.38-MC26.4.1-windows-x86_64.clot'
            $binaryPath = Join-Path $checkDir $binaryName
            Copy-Item -LiteralPath $localClot -Destination $binaryPath
            $hash = (Get-FileHash -LiteralPath $binaryPath -Algorithm SHA256).Hash.ToLowerInvariant()
            $checksum = Join-Path $checkDir "$binaryName.sha256"
            [IO.File]::WriteAllText($checksum, "$hash  $binaryName`n", (New-Object System.Text.UTF8Encoding($false)))
            $files += $binaryPath
            $files += $checksum
        }
        # Direct GitHub attachments only; the registry draft keeps only source layers.
        # A draft tag is not a registry publication. Never overwrite an existing release.
        & gh release create v0.0.38 @files --repo $Repository --target $sha --title 'Jade for Marrow v0.0.38 - development preview' --notes-file (Join-Path $root 'RELEASE-NOTES.md') --draft --prerelease
        if ($LASTEXITCODE -ne 0) { throw 'Draft creation failed. Review GitHub CLI output.' }
        Write-Host "Draft created: https://github.com/$Repository/releases" -ForegroundColor Green
        Write-Host 'Review the draft and test the rebuilt clot before publishing. The broader parity checklist remains open. Do not submit registry draft yet.'
    } finally { if (Test-Path $checkDir) { Remove-Item -LiteralPath $checkDir -Recurse -Force } }
} finally { Pop-Location }
