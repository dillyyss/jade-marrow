# Invoke with the CLI that supports MarrowMC/marrow#1010.
function New-JadeRegistrySource([string]$OutputRoot) {
    $dest = Join-Path $OutputRoot 'source/jade_marrow'
    if (Test-Path $dest) { throw "Existing registry stage at $dest" }
    New-Item -ItemType Directory -Path (Split-Path $dest) -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'jade_marrow') -Destination $dest -Recurse
    $manifest = Join-Path $dest 'marrow.blood'
    $source = [IO.File]::ReadAllText($manifest).Replace("`r", "")
    if (!$source.Contains('keybinds:')) { throw 'Missing declarative Controls bindings.' }
    return $dest
}
