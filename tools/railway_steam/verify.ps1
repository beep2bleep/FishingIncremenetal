$ErrorActionPreference = 'Stop'
$railwayRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
& python -X utf8 (Join-Path $railwayRoot 'tools/railway_demo/localize.py') --check
if ($LASTEXITCODE -ne 0) { throw 'Railway Fury translation catalog audit failed.' }
$railwayRuntime = Join-Path $PSScriptRoot 'pack_runtime'
$railwaySdk = Join-Path $railwayRoot 'FeedingABlackHoldGame/addons/godotsteam/win64'
$railwayNested = Join-Path $railwayRuntime 'addons/godotsteam/win64'
New-Item -ItemType Directory -Force $railwayNested | Out-Null
if (Get-ChildItem -LiteralPath $railwayRuntime -Recurse -File -Filter '*.gd') { throw 'No source fallback may exist in the probe directory.' }
foreach ($railwayDll in @('libgodotsteam.windows.template_debug.x86_64.dll','libgodotsteam.windows.template_release.x86_64.dll','steam_api64.dll')) {
    Copy-Item -LiteralPath (Join-Path $railwaySdk $railwayDll) -Destination $railwayRuntime -Force
    Copy-Item -LiteralPath (Join-Path $railwaySdk $railwayDll) -Destination $railwayNested -Force
}
foreach ($railwayEdition in @('Full','Demo')) {
    $railwayExe = if ($railwayEdition -eq 'Full') { 'RailwayFury' } else { 'RailwayFuryDemo' }
    $railwayPack = Join-Path $railwayRoot "Build - RailwayFury/Steam/$railwayEdition/$railwayExe.pck"
    $railwayLog = Join-Path $PSScriptRoot "probe_$railwayEdition.log"
    & (Join-Path $railwayRoot 'Godot/Godot_v4.6-stable_win64_console.exe') --headless --path $railwayRuntime --main-pack $railwayPack --script (Join-Path $railwayRoot 'FeedingABlackHoldGame/Games/RowDivers/Tools/ProbeSteamPack.gd') *> $railwayLog
    if ($LASTEXITCODE -ne 0) { throw "$railwayEdition pack probe failed." }
    $railwayText = Get-Content -LiteralPath $railwayLog -Raw
    if ($railwayText -notmatch 'STEAM PACK: 22 checks; 0 failures' -or $railwayText -match 'SCRIPT ERROR|No loader found|Failed loading resource|Failed to load script') { throw "$railwayEdition pack is incomplete. See $railwayLog" }
    Write-Output "$railwayEdition passed 22 independent packaged-runtime checks."

    $languageLog = Join-Path $PSScriptRoot "localization_$railwayEdition.log"
    $languageProbe = Join-Path $railwayRoot 'FeedingABlackHoldGame/Games/RowDivers/Tools/VerifySteamLocalization.gd'
    & (Join-Path $railwayRoot 'Godot/Godot_v4.6-stable_win64_console.exe') --headless --path $railwayRuntime --main-pack $railwayPack --script $languageProbe *> $languageLog
    $languageText = Get-Content -LiteralPath $languageLog -Raw
    if ($LASTEXITCODE -ne 0 -or $languageText -match 'SCRIPT ERROR' -or $languageText -notmatch 'Steam localization 17 locales, [1-9][0-9]* messages, 0 mismatches') {
        throw "$railwayEdition localization failed. See $languageLog"
    }
    Write-Output "$railwayEdition passed localization checks in all 17 languages."
}
