[CmdletBinding()]
param([string]$Instance = "$env:APPDATA\PrismLauncher\instances\Marrow-26.4.1")
$ErrorActionPreference = 'Stop'
$mc = Join-Path $Instance '.minecraft'
$cli = Join-Path $mc 'marrow\marrow.exe'
$mount = 'Jade-Marrow-0.0.1-MC26.4.1.clot'
$dest = Join-Path $mc "mods\$mount"
$manifest = Get-Content (Join-Path $PSScriptRoot 'jade_marrow\marrow.blood') -Raw
if ($manifest -notmatch 'version:\s*"([0-9]+\.[0-9]+\.[0-9]+)"') { throw 'Missing Jade version' }
$version = $Matches[1]
$source = Join-Path $PSScriptRoot "build\Jade-Marrow-$version-MC26.4.1.clot"
if (!(Select-String -LiteralPath (Join-Path $Instance 'instance.cfg') -Pattern $mount -SimpleMatch -Quiet)) { throw 'Expected JVM mount is missing.' }
$report = (& $cli inspect $source --json | ConvertFrom-Json)
if ($LASTEXITCODE -or !$report.digest_ok -or $report.mc -ne '26.4.1' -or $report.mod_count -ne 1 -or $report.mcnt -ne 7 -or $report.mods[0].id -ne 'jade-marrow' -or $report.mods[0].version -ne $version) { throw 'Unexpected Jade build or native content. Check inspect output.' }
$hash = (Get-FileHash $source).Hash
if ((Get-FileHash $dest).Hash -eq $hash) { Write-Host "Jade $version is already installed."; return }
if (Get-Process java,javaw -ErrorAction SilentlyContinue) { throw 'Check that Minecraft is closed before installing.' }
$backup = Join-Path $PSScriptRoot ('build\prism-' + [guid]::NewGuid().ToString('N') + '.clot')
Copy-Item -LiteralPath $dest -Destination $backup
try {
    Copy-Item -LiteralPath $source -Destination $dest -Force
    if ((Get-FileHash $dest).Hash -ne $hash) { throw 'Jade installation verification failed.' }
} catch {
    Copy-Item -LiteralPath $backup -Destination $dest -Force
    throw
}
Write-Host "Installed Jade $version. Backup saved at $backup."
