[CmdletBinding()]
param([string]$Jar = "$env:APPDATA\PrismLauncher\libraries\com\mojang\minecraft\26.4.1\minecraft-26.4.1-client.jar")
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$source = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'jade_marrow/lib.blood')
function Read-JadeJson($Entry) {
    $reader = [IO.StreamReader]::new($Entry.Open())
    try { $reader.ReadToEnd() | ConvertFrom-Json } finally { $reader.Dispose() }
}
function Test-JadeKeys($Label, $Expected, $Actual) {
    if (!$Expected -or !$Actual) { throw "Empty catalog for $Label" }
    $diff = Compare-Object -CaseSensitive -ReferenceObject @($Expected) -DifferenceObject @($Actual)
    if ($diff) { throw "$Label mismatch (<= game, => Blood) $($diff | Out-String)" }
    Write-Output "$Label matched $(@($Expected).Count) entries"
}
function Get-JadeLiterals([string]$Body) {
    foreach ($m in [regex]::Matches($Body, '"([a-z0-9_]+)"')) { $m.Groups[1].Value }
}
$zip = [IO.Compression.ZipFile]::OpenRead($Jar)
try {
    $lang = Read-JadeJson ($zip.GetEntry('assets/minecraft/lang/en_us.json'))
    $works = $zip.Entries | Where-Object FullName -like 'data/minecraft/painting_variant/*.json'
    $noAuthor = foreach ($entry in $works) {
        $id = $entry.Name.Replace('.json','')
        $data = Read-JadeJson $entry
        if ($data.title.translate -cne "painting.minecraft.$id.title" -or !$lang.($data.title.translate)) { throw "Missing title for $id" }
        if (!$data.author) { $id }
        elseif ($data.author.translate -cne "painting.minecraft.$id.author" -or !$lang.($data.author.translate)) { throw "Missing artist for $id" }
    }
    $catalog = [regex]::Match($source,'(?s)priv fn painting_path\(.*?variant_lookup').Value
    $exceptions = [regex]::Match($source,'(?s)priv fn painting_has_author\(.*?\}').Value
    Test-JadeKeys 'Paintings' ($works.Name -creplace '\.json$','') (Get-JadeLiterals $catalog)
    Test-JadeKeys 'Unsigned works' $noAuthor (Get-JadeLiterals $exceptions)
    $songs = $zip.Entries | Where-Object FullName -like 'data/minecraft/jukebox_song/*.json'
    $mapping = foreach ($m in [regex]::Matches($source,'id_hash_full\("minecraft:music_disc_(\w+)"\) \{ return "(\w+)" \}')) {
        $id = $m.Groups[1].Value
        if ($id -cne $m.Groups[2].Value -or !$lang."jukebox_song.minecraft.$id" -or !$zip.GetEntry("assets/minecraft/items/music_disc_$id.json")) { throw "Invalid disc $id" }
        $id
    }
    Test-JadeKeys 'Jukebox songs' ($songs.Name -creplace '\.json$','') $mapping
    foreach ($type in 'chicken','pig','cow','frog','cat','wolf','zombie_nautilus') {
        $files = $zip.Entries | Where-Object FullName -like "data/minecraft/$($type)_variant/*.json"
        $match = [regex]::Match($source,('id == "minecraft:' + $type + '"[^\n]*\{\s+let paths:[^=]+=\s*\[([^\]]+)\]'))
        Test-JadeKeys $type ($files.Name -creplace '\.json$','') (Get-JadeLiterals $match.Groups[1].Value)
    }
} finally { $zip.Dispose() }
