[CmdletBinding()]
param([string]$Sdk = "$env:LOCALAPPDATA\marrow\sdk", [string]$Repository = 'dillyyss/jade-marrow')
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$source = Join-Path $root 'jade_marrow'
$out = Join-Path $root 'release-prep'
if ($Repository -notmatch '^[A-Za-z0-9-]+/[A-Za-z0-9_.-]+$' -or $Repository -match '^MarrowMC/') { throw 'Use a community-owned GitHub repository.' }
if (Test-Path -LiteralPath $out) { throw "Move or remove the old $out folder first; refusing stale release artifacts." }
& (Join-Path $root 'Build-Jade.ps1') -Sdk $Sdk
New-Item -ItemType Directory -Path $out | Out-Null
$layerDir = Join-Path $out 'layers'
$raw = & marrow pack $source -o $layerDir --json
if ($LASTEXITCODE -ne 0) { throw 'Source pack failed.' }
$report = ($raw -join "`n") | ConvertFrom-Json
if (!$report.ok -or @($report.layers).Count -ne 2) { throw 'Expected exactly one source code and one assets layer.' }
$version = '0.0.18'
$tag = "v$version"
$layers = @()
foreach ($layer in $report.layers) {
    if ($layer.kind -notin @('code','assets') -or $layer.blake3 -notmatch '^[0-9a-f]{64}$' -or $layer.file -notmatch '^[A-Za-z0-9_.-]+$') { throw 'Invalid pack layer receipt.' }
    $file = Get-Item -LiteralPath (Join-Path $layerDir $layer.file)
    if ($file.Length -ne [int64]$layer.size) { throw "Layer size mismatch: $($layer.file)" }
    $layers += [ordered]@{kind=$layer.kind; blake3=$layer.blake3; size=[int64]$layer.size; urls=@("https://github.com/$Repository/releases/download/$tag/$($layer.file)")}
}
if (@($layers | Where-Object {$_.kind -eq 'code'}).Count -ne 1 -or @($layers | Where-Object {$_.kind -eq 'assets'}).Count -ne 1) { throw 'Pack layers must have distinct code and assets kinds.' }
$entry = [ordered]@{
    schema=1; id='jade-marrow'; name='Jade (Unofficial Marrow Edition)';
    summary='Unofficial native Jade tooltip port for Marrow. Early source preview.';
    category='utility'; owners=@(($Repository -split '/')[0]); author='Snownee and contributors; unofficial port by dillyyss';
    official=$false; license='CC-BY-NC-SA-4.0'; side='both'; repo="https://github.com/$Repository";
    upstream=[ordered]@{name='Jade'; repo='Snownee/Jade'; url='https://github.com/Snownee/Jade'; license='CC-BY-NC-SA-4.0'};
    needs_pc_access=$false;
    versions=@([ordered]@{version=$version; mc='26.4.1'; released=[DateTime]::UtcNow.ToString('yyyy-MM-dd');
        notes='Early source preview targeting Marrow SDK 0.3.8. Beehive provider and private multiplayer transport.';
        yanked=$false; caps=@('Hud','WorldRead','Input','Save','Assets','Net'); needs_pc_access=$false; layers=$layers})
}
$utf8 = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllText((Join-Path $out 'pack-receipt.json'), ($report | ConvertTo-Json -Depth 12), $utf8)
[IO.File]::WriteAllText((Join-Path $out 'jade-marrow.registry-draft.json'), ($entry | ConvertTo-Json -Depth 12), $utf8)
Write-Host "Source layers and registry DRAFT: $out" -ForegroundColor Green
Write-Warning 'DO NOT submit the registry draft yet: unofficial CI disables content export (native Jade keybinds). GitHub source release can be prepared separately.'
