[CmdletBinding()]
param([string]$Sdk = "$env:LOCALAPPDATA\marrow\sdk", [string]$Repository = 'dillyyss/jade-marrow')
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$source = Join-Path $root 'jade_marrow'
$out = Join-Path $root 'registry-prep-0.0.51'
if ($Repository -notmatch '^[A-Za-z0-9-]+/[A-Za-z0-9_.-]+$' -or $Repository -match '^MarrowMC/') { throw 'Use a community-owned GitHub repository.' }
if (Test-Path -LiteralPath $out) { throw "Move or remove the old $out folder first; refusing stale release artifacts." }
& (Join-Path $root 'Build-Jade.ps1') -Sdk $Sdk
New-Item -ItemType Directory -Path $out | Out-Null
$layerDir = Join-Path $out 'layers'
. (Join-Path $root 'Registry-Source.ps1')
$staged = New-JadeRegistrySource $out
$probe = Join-Path $out 'no-export.clot'
& marrow fuse --compile $staged --no-export-content --mc 26.4.1 --sdk $Sdk --release -o $probe
if ($LASTEXITCODE) { throw 'Registry CLI must support declarative keybinds (Marrow #1010).' }
$inspection = (& marrow inspect $probe --json | ConvertFrom-Json)
if (!$inspection.digest_ok -or $inspection.mcnt -ne 9) { throw 'Registry build did not preserve all nine native bindings.' }
$direct = Join-Path $root 'build/Jade-Marrow-0.0.51-MC26.4.1.clot'
function Get-JadeContentBytes([string]$File) {
    $info = (& marrow inspect $File --json | ConvertFrom-Json)
    $section = $info.sections | Where-Object { $_.name -eq 'CONTENT_DEFS' }
    if (!$info.digest_ok -or $section.elems -ne 9 -or !$section.bytes) { throw "Invalid content table in $File" }
    return [Convert]::ToBase64String([IO.File]::ReadAllBytes($File), $section.offset, $section.bytes)
}
if ((Get-JadeContentBytes $direct) -cne (Get-JadeContentBytes $probe)) { throw 'Native binding data differs between the two builds.' }
$raw = & marrow pack $staged -o $layerDir --json
if ($LASTEXITCODE -ne 0) { throw "Source pack failed. $raw" }
$report = ($raw -join "`n") | ConvertFrom-Json
if (!$report.ok -or @($report.layers).Count -ne 2) { throw 'Expected exactly one source code and one assets layer.' }
$version = '0.0.51'
$tag = "v$version"
$layers = @()
foreach ($layer in $report.layers) {
    if ($layer.kind -notin @('code','assets') -or $layer.blake3 -notmatch '^[0-9a-f]{64}$' -or $layer.file -notmatch '^[A-Za-z0-9_.-]+$') { throw 'Invalid pack layer receipt.' }
    $file = Get-Item -LiteralPath (Join-Path $layerDir $layer.file)
    if ($file.Length -ne [int64]$layer.size) { throw "Layer size mismatch: $($layer.file)" }
    if ($layer.kind -eq 'assets') { & (Join-Path $root 'Test-JadeAssets.ps1') -Layer $file.FullName }
    $layers += [ordered]@{kind=$layer.kind; blake3=$layer.blake3; size=[int64]$layer.size; urls=@("https://github.com/$Repository/releases/download/$tag/$($layer.file)")}
}
if (@($layers | Where-Object {$_.kind -eq 'code'}).Count -ne 1 -or @($layers | Where-Object {$_.kind -eq 'assets'}).Count -ne 1) { throw 'Pack layers must have distinct code and assets kinds.' }
$entry = [ordered]@{
    schema=1; id='jade-marrow'; name='Jade (Unofficial Marrow Edition)';
    summary='See what you are looking at, from crop growth and mob health to furnace progress and chest contents. Unofficial port of Jade by Snownee.';
    category='utility'; owners=@(($Repository -split '/')[0]); author='Snownee and contributors; unofficial port by dillyyss';
    official=$false; license='CC-BY-NC-SA-4.0'; side='both'; repo="https://github.com/$Repository";
    upstream=[ordered]@{name='Jade'; repo='Snownee/Jade'; url='https://github.com/Snownee/Jade'; license='CC-BY-NC-SA-4.0'};
    cover="https://raw.githubusercontent.com/$Repository/$tag/docs/jade.png"
    permissions=@('Read nearby world','Multiplayer sync','Save mod data','On-screen UI','Keyboard & mouse input','Read mod assets','Graphics & effects')
    needs_pc_access=$false;
    versions=@([ordered]@{version=$version; mc='26.4.1'; released=[DateTime]::UtcNow.ToString('yyyy-MM-dd');
        notes='Requires Marrow 0.3.15. Adds plugin cards, secondary popups and Always Use List Mode. Matching private v20 peers required for server data.';
        yanked=$false; caps=@('Hud','Render','WorldRead','Input','Save','Assets','Net'); needs_pc_access=$false; layers=$layers})
}
# Keep every published version and registry-built platform layer unchanged.
try {
    $published = Invoke-RestMethod -Uri "https://raw.githubusercontent.com/MarrowMC/registry/main/mods/jade-marrow.json" -TimeoutSec 20
} catch {
    Write-Warning 'Raw registry unavailable. Retrying the same main branch file via the GitHub Contents API.'
    $published = Invoke-RestMethod -Uri 'https://api.github.com/repos/MarrowMC/registry/contents/mods/jade-marrow.json?ref=main' -Headers @{Accept='application/vnd.github.raw+json'} -TimeoutSec 20
    if ($published -is [string]) { $published = $published | ConvertFrom-Json }
}
if (!$published.versions -or !$published.versions[-1].version) { throw 'Missing published registry history.' }
if ($published.id -ne $entry.id -or $published.repo -ne $entry.repo -or $published.official -ne $false -or $published.license -ne $entry.license) { throw 'Unexpected registry identity.' }
if ($published.versions.version -contains $version) { throw 'Version already published.' }
$published.versions = @($published.versions) + @($entry.versions)
$published.permissions = @($entry.permissions)
$entry = $published
$utf8 = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllText((Join-Path $out 'pack-receipt.json'), ($report | ConvertTo-Json -Depth 12), $utf8)
[IO.File]::WriteAllText((Join-Path $out 'jade-marrow.registry-draft.json'), ($entry | ConvertTo-Json -Depth 12), $utf8)
Write-Host "Source layers and registry DRAFT: $out" -ForegroundColor Green
Write-Warning 'Verify the registry runtime supports #1010 and published URLs match the receipt before submitting.'
