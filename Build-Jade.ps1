[CmdletBinding()]
param([string]$Sdk = "$env:LOCALAPPDATA\marrow\sdk")
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$source = Join-Path $root 'jade_marrow'
$out = Join-Path $root 'build'
$clot = Join-Path $out 'Jade-Marrow-0.0.43-MC26.4.1.clot'
foreach ($cmd in @('marrow','blood')) {
    if (!(Get-Command $cmd -ErrorAction SilentlyContinue)) { throw "$cmd is not on PATH." }
}
$Sdk = (Resolve-Path -LiteralPath $Sdk).Path
$service = Join-Path $Sdk 'packages\sdk\services_v2.blood'
$state = Join-Path $Sdk 'packages\sdk\state.blood'
if (!(Test-Path $service) -or !(Test-Path $state)) { throw 'Supply -Sdk with the installed Marrow 0.3.15 SDK root.' }
foreach ($method in @('beehive_info','entity_attr_value','entity_attr_base_value','block_state_prop','player_may_interact','block_entity_info','entity_details','entity_query_box','item_ex','container_info','container_slot_get','redstone_signal','block_tool_check_for','entity_block_state','campfire_info','villager_info','villager_restock','entity_drop_timer','entity_effects_ex','sign_is_waxed','player_ender_chest_slots','component_read','component_intern_client','client_clip','block_properties','block_destroy_info','entity_pose_info','mannequin_description','comparator_output_signal','trial_spawner_cooldown_ticks','zombie_villager_conversion_ticks','copper_golem_weather_state')) {
    if (!(Select-String -LiteralPath $service -Pattern "fn $method\(" -Quiet)) { throw "SDK lacks $method; install Marrow 0.3.15 or newer compatible SDK." }
}
if (!(Select-String -LiteralPath $state -Pattern 'pub fn state_claim_client' -Quiet)) { throw 'SDK lacks separate state domains.' }
$env:MARROW_SDK = $Sdk
New-Item -ItemType Directory -Path $out -Force | Out-Null
$stageRoot = Join-Path $out ('.stage-' + [Guid]::NewGuid().ToString('N'))
$stage = Join-Path $stageRoot 'jade_marrow'
$assetRoot = Join-Path $stageRoot 'vfs'
$tempClot = Join-Path $out 'Jade-Marrow-0.0.43-MC26.4.1.pending.clot'
Push-Location $root
try {
    & marrow test $source --all-errors
    if ($LASTEXITCODE -ne 0) { throw 'Jade test/compile failed. Nothing installed or published.' }
    New-Item -ItemType Directory -Path $stageRoot,$assetRoot -Force | Out-Null
    Copy-Item -LiteralPath $source -Destination $stage -Recurse
    Move-Item -LiteralPath (Join-Path $stage 'assets') -Destination $assetRoot
    if (Test-Path $tempClot) { Remove-Item -LiteralPath $tempClot -Force }
    & marrow fuse --compile $stage --mc 26.4.1 --sdk $Sdk --release --assets-dir $assetRoot -o $tempClot
    if ($LASTEXITCODE -ne 0 -or !(Test-Path $tempClot)) { throw 'Jade fuse failed. Nothing installed or published.' }
    $inspect = & marrow inspect $tempClot --json
    if ($LASTEXITCODE -ne 0) { throw 'Jade inspect failed. Nothing installed or published.' }
    $inspect | Set-Content -LiteralPath (Join-Path $out 'inspect.json') -Encoding UTF8
    Move-Item -LiteralPath $tempClot -Destination $clot -Force
    Write-Host "Built: $clot" -ForegroundColor Green
    Write-Host 'Run the live checklist in VALIDATION.md before publishing.'
} finally {
    if (Test-Path -LiteralPath $stageRoot) { Remove-Item -LiteralPath $stageRoot -Recurse -Force }
    if (Test-Path -LiteralPath $tempClot) { Remove-Item -LiteralPath $tempClot -Force }
    Pop-Location
}
