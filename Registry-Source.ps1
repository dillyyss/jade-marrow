# Invoke with the CLI that supports MarrowMC/marrow#1010.
function New-JadeRegistrySource([string]$OutputRoot) {
    $dest = Join-Path $OutputRoot 'source/jade_marrow'
    if (Test-Path $dest) { throw "Existing registry stage at $dest" }
    New-Item -ItemType Directory -Path (Split-Path $dest) -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'jade_marrow') -Destination $dest -Recurse
    $manifest = Join-Path $dest 'marrow.blood'
    $source = [IO.File]::ReadAllText($manifest).Replace("`r", "")
    $fields = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'registry/keybinds.txt')).Replace("`r", "").TrimEnd()
    if ($source.Contains('keybinds:') -or !$source.Contains('    deps:')) { throw 'Review the keybind manifest before packing.' }
    [IO.File]::WriteAllText($manifest, $source.Replace('    deps:', $fields + "`n    deps:"), [Text.UTF8Encoding]::new($false))
    return $dest
}
