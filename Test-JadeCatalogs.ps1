[CmdletBinding()]
param([string]$Jar = "$env:APPDATA\PrismLauncher\libraries\com\mojang\minecraft\26.4.1\minecraft-26.4.1-client.jar")
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$source = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'jade_marrow/lib.blood')
# Every declarative settings row must survive both draft and profile copies.
$rows = [regex]::Matches($source, 'h \+= cfg_(?:bool|cycle|int_slider|slider)\("([^"]+)", "?([^",]+)')
if ($rows.Count -lt 80) { throw "Only $($rows.Count) declarative settings found. Review the row matcher." }
$seen = @{}
foreach ($row in $rows) {
    $key = $row.Groups[1].Value
    $default = $row.Groups[2].Value -replace '(u32|f32)$',''
    if ($seen.ContainsKey($key)) { throw "Duplicate settings row $key" }
    $seen[$key] = $true
    $pair = '"' + $key + '", "' + $default + '"'
    if (!$source.Contains('cfg_copy(' + $pair + ', commit)')) { throw "Missing or inconsistent draft default for $key" }
    if (!$source.Contains('profile_copy_setting(src, dst, ' + $pair + ')')) { throw "Missing or inconsistent profile default for $key" }
}
Write-Host "Verified draft and profile defaults for $($rows.Count) declarative settings"
# Card layout has distinct controls, but must use exactly the same keys,
# captions, bounds, defaults and secondary order as the list.
$listRows = [regex]::Matches($source, 'h \+= cfg_(bool|int_slider|cycle)\("plugin\.([^"]+)", (.+?), x, y \+ h,')
$cards = [regex]::Matches($source, 'if i == (\d+)u64 \{ return \("plugin\.([^"]+)","([^"]+)","([^"]+)","minecraft:([^"]+)",(\d+)u64\) \}')
$children = [regex]::Matches($source, 'let _: f32 = popup_(bool|slider)\("plugin\.([^"]+)", (.+?),x,y\+(\d+)\.0f32,w,opacity,inert\)')
$primary = 0
$secondary = 0
$remaining = 0
foreach ($row in $listRows) {
    $path = $row.Groups[2].Value
    $argsText = $row.Groups[3].Value
    if ($path.Split('.').Length -eq 2) {
        if ($remaining -ne 0 -or $primary -ge $cards.Count) { throw "Card count mismatch at $path" }
        $card = $cards[$primary]
        $label = $card.Groups[3].Value
        $default = $card.Groups[4].Value
        if ([int]$card.Groups[1].Value -ne $primary -or $card.Groups[2].Value -cne $path -or
            ($argsText -creplace ', choices, labels$','') -cne ('"' + $default + '", "' + $label + '"')) { throw "Card mismatch at $path" }
        $parent = $path
        $remaining = [int]$card.Groups[6].Value
        $offset = 0
        $primary++
    } else {
        if ($remaining -le 0 -or !$path.StartsWith($parent + '.') -or $secondary -ge $children.Count) { throw "Wrong parent for $path" }
        $child = $children[$secondary]
        if ($child.Groups[2].Value -cne $path -or $child.Groups[3].Value -cne $argsText -or
            [int]$child.Groups[4].Value -ne $offset -or $child.Groups[1].Value -cne ($row.Groups[1].Value -replace '^int_','')) { throw "Popup mismatch at $path" }
        $offset += 26
        $secondary++
        $remaining--
    }
}
if (!$primary -or $primary -ne $cards.Count -or $secondary -ne $children.Count -or $remaining) { throw 'Incomplete card catalog' }
Write-Host "Verified $primary primary and $secondary secondary plugin controls"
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
    $net = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'jade_marrow/network.blood')
    $boxes = $zip.Entries | Where-Object FullName -match '^assets/minecraft/blockstates/[^/]*(shulker_box|copper_chest)\.json$'
    $boxList = [regex]::Match($source,'let boxes: \[str; 25\] = \[([^\]]+)\]').Groups[1].Value
    Test-JadeKeys 'Copper chests and shulker boxes' ($boxes.Name -creplace '\.json$','') (Get-JadeLiterals ($boxList.Replace('minecraft:','')))
    $shelves = $zip.Entries | Where-Object FullName -like 'assets/minecraft/items/*_shelf.json'
    $list = [regex]::Match($net,'let shelves: \[str; 13\] = \[([^\]]+)\]').Groups[1].Value
    Test-JadeKeys 'Shelf materials' ($shelves.Name -creplace '\.json$','') (Get-JadeLiterals ($list.Replace('minecraft:','')))
    $fx = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'jade_marrow/effects.blood')
    $ids = @(Get-JadeLiterals ([regex]::Match($fx,'let paths: \[str; 41\] = \[([^\]]+)\]').Groups[1].Value))
    $colors = @([regex]::Matches(([regex]::Match($fx,'let colors: \[u32; 41\] = \[([^\]]+)\]').Groups[1].Value),'(\d+)u32') | ForEach-Object { [int]$_.Groups[1].Value })
    if ($ids.Count -ne 41 -or $colors.Count -ne 41) { throw 'Incomplete vanilla effect table' }
    foreach ($id in $ids) { if (!$lang."effect.minecraft.$id") { throw "Missing effect name $id" } }
    $javap = "$env:APPDATA\PrismLauncher\java\java-runtime-epsilon\bin\javap.exe"
    if (!(Test-Path $javap)) { $javap = (Get-Command javap -ErrorAction Stop).Source }
    $english = Get-Content -Encoding UTF8 -Raw -LiteralPath (Join-Path $PSScriptRoot 'jade_marrow/assets/jade/lang/en_us.json') | ConvertFrom-Json
    $keyList = @([regex]::Matches($source,'(?:tr\(|key = )"((?:config\.jade|gui\.jade|jade)\.[^"$]+)"') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique -CaseSensitive)
    if ($keyList.Count -lt 100) { throw 'Jade localization key scan is incomplete' }
    foreach ($key in $keyList) {
        if ($english.PSObject.Properties.Name -cnotcontains $key) { throw "Missing original Jade translation $key" }
    }
    Write-Output "Verified $($keyList.Count) static Jade translation keys"
    $bossCode = & $javap -classpath $Jar -c net.minecraft.client.gui.components.BossHealthOverlay
    if ($LASTEXITCODE) { throw 'Could not inspect vanilla boss layout' }
    $loop = $bossCode -join ' '
    if ($loop -notmatch 'bipush\s+12\b.*?bipush\s+91\b.*?bipush\s+10\b.*?bipush\s+9\b.*?guiHeight:.*?iconst_3.*?idiv.*?if_icmplt') {
        throw 'Inspect changed vanilla boss row offsets, width and cutoff before building'
    }
    $heart = & $javap -classpath $Jar -c net.minecraft.world.level.block.state.properties.CreakingHeartState
    if ($LASTEXITCODE) { throw 'Could not inspect creaking heart states' }
    $states = foreach ($line in $heart) {
        if ($line -cmatch '// String ([a-z_]+)$') { $Matches[1] }
    }
    Test-JadeKeys 'Creaking heart states' @('awake','dormant','uprooted') $states
    $effectCode = & $javap -p -classpath $Jar -c net.minecraft.world.effect.MobEffects
    if ($LASTEXITCODE) { throw 'Could not inspect vanilla effect declarations' }
    $index = 0
    for ($i=0; $i -lt $effectCode.Count; $i++) {
        if ($effectCode[$i] -notmatch 'MobEffectIds\.(\w+):') { continue }
        $id = $Matches[1].ToLowerInvariant()
        $line = $effectCode[($i+1)..($i+10)] | Where-Object { $_ -match '// int ' } | Select-Object -First 1
        if ($id -cne $ids[$index] -or $line -notmatch '// int (\d+)' -or [int]$Matches[1] -ne $colors[$index]) { throw "Effect color or order mismatch for $id" }
        $index++
    }
    if ($index -ne $ids.Count) { throw 'Effect count mismatch' }
    Write-Output "Effect names, order and colors matched $index entries"
    foreach ($level in 1..5) { if (!$lang."merchant.level.$level") { throw "Missing merchant rank $level" } }
    $tools = @('shears','wooden_sword')
    foreach ($family in 'pickaxe','axe','shovel','hoe') {
        foreach ($tier in 'wooden','golden','stone','copper','iron','diamond','netherite') { $tools += "${tier}_$family" }
    }
    foreach ($tool in $tools) { if (!$zip.GetEntry("assets/minecraft/items/$tool.json")) { throw "Missing vanilla tool $tool" } }
    Write-Output "Harvest tools matched $($tools.Count) item models"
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
    $ench = @($zip.Entries | Where-Object FullName -like 'data/minecraft/enchantment/*.json' | Sort-Object Name)
    $order = (Read-JadeJson ($zip.GetEntry('data/minecraft/tags/enchantment/tooltip_order.json'))).values
    $ranks = foreach ($entry in $ench) {
        $rank = [array]::IndexOf($order, "minecraft:$($entry.Name.Split('.')[0])")
        if ($rank -lt 0) { throw "Missing tooltip position for $entry" }
        "$($rank)u32"
    }
    if (!$source.Contains("let ranks: [u32; 43] = [$($ranks -join ',')]")) { throw 'Enchantment tooltip order changed' }
    $curses = (Read-JadeJson ($zip.GetEntry('data/minecraft/tags/enchantment/curse.json'))).values
    for ($i=0; $i -lt $ench.Count; $i++) {
        $id = $ench[$i].Name.Split('.')[0]
        $data = Read-JadeJson $ench[$i]
        $name = $lang."enchantment.minecraft.$id"
        $curse = ($curses -contains "minecraft:$id").ToString().ToLowerInvariant()
        $line = 'if index == {0}u32 {{ return ("{1}","{2}",{3}u32,{4}) }}' -f $i,$id,$name,$data.max_level,$curse
        if (!$source.Contains($line)) { throw "Unexpected enchantment $id at $i" }
    }
    if ($ench.Count -ne 43) { throw 'Recheck the protocol enchantment indices' }
    Write-Output "Enchantment entries verified $($ench.Count)"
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
