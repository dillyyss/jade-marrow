[CmdletBinding()]
param([string]$ToolRoot)
if (!$ToolRoot) { $ToolRoot = Join-Path $PSScriptRoot "build\tools312" }
$ErrorActionPreference = 'Stop'
$oldPath = $env:Path
$oldSdk = $env:MARROW_SDK
try {
    $sdk = (Resolve-Path (Join-Path $ToolRoot 'unpacked')).Path
    $bloodBin = Join-Path $ToolRoot 'blood\bin'
    if (!(Test-Path (Join-Path $bloodBin 'blood.exe'))) {
        $bloodBin = Join-Path $PSScriptRoot 'build\tools311\blood\bin'
    }
    $env:Path = "$bloodBin;$sdk\bin;$oldPath"
    $env:MARROW_SDK = $sdk
    $mv = & marrow --version
    $bv = & blood --version
    Write-Host "$mv / $bv"
    if ($mv -ne 'marrow 0.3.12' -or $bv -notlike 'blood 0.0.23 *') { throw 'Unexpected compiler or CLI version' }
    & (Join-Path $PSScriptRoot 'Build-Jade.ps1') -Sdk $sdk
} finally {
    $env:Path = $oldPath
    $env:MARROW_SDK = $oldSdk
}
