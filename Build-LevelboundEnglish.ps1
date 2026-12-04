<#
.SYNOPSIS
Baut das Plugin "Levelbound English" nach Tools\LevelboundEnglish\dist\Senfdeckel-LevelboundEnglish\.

.DESCRIPTION
- Kompiliert mit dem in Windows enthaltenen csc.exe (.NET Framework 4, C# 5), wie VPO Prop Fix.
- Referenzen: BepInEx.dll und 0Harmony.dll aus dem BepInExPack in downloads\ (Version laut Tools\mods.json),
  UnityEngine-Dateien aus server\valheim_server_Data\Managed. Levelbound selbst wird nicht referenziert (Zugriff per Name).
- Ergebnis: dist\Senfdeckel-LevelboundEnglish\LevelboundEnglish.dll und dist\Senfdeckel-LevelboundEnglish.sha256.txt.
  Gehoert nur zu den Spielern nach BepInEx\plugins\Senfdeckel-LevelboundEnglish\ (nicht auf den Server).

.EXAMPLE
.\Tools\LevelboundEnglish\Build-LevelboundEnglish.ps1
#>
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$root = Split-Path -Parent (Split-Path -Parent $here)
$src = Join-Path $here 'src'
$out = Join-Path $here 'dist\Senfdeckel-LevelboundEnglish'

$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if (-not (Test-Path $csc)) { $csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319\csc.exe' }
if (-not (Test-Path $csc)) { throw 'csc.exe (.NET Framework 4) nicht gefunden.' }

$mods = Get-Content (Join-Path $root 'Tools\mods.json') -Raw | ConvertFrom-Json
$bep = $mods.packages | Where-Object { $_.kind -eq 'bepinex' } | Select-Object -First 1
$core = Join-Path $root ("downloads\{0}-{1}-{2}\extracted\BepInExPack_Valheim\BepInEx\core" -f $bep.namespace, $bep.name, $bep.version)
foreach ($n in 'BepInEx.dll', '0Harmony.dll') { if (-not (Test-Path (Join-Path $core $n))) { throw "$n fehlt in $core. Erst Tools\Install-Mods.ps1 -DownloadOnly." } }
$managed = Join-Path $root 'server\valheim_server_Data\Managed'
$gameRefs = @('UnityEngine.dll', 'UnityEngine.CoreModule.dll', 'netstandard.dll') | ForEach-Object { Join-Path $managed $_ } | Where-Object { Test-Path $_ }
if (-not ($gameRefs | Where-Object { $_ -like '*\UnityEngine.CoreModule.dll' })) { throw "UnityEngine.CoreModule.dll fehlt in $managed." }

if (Test-Path $out) { Remove-Item $out -Recurse -Force }
New-Item -ItemType Directory -Force $out | Out-Null

$dll = Join-Path $out 'LevelboundEnglish.dll'
$refArgs = @(("/r:" + (Join-Path $core 'BepInEx.dll')), ("/r:" + (Join-Path $core '0Harmony.dll')), '/r:System.dll', '/r:System.Core.dll') +
           ($gameRefs | ForEach-Object { "/r:$_" })
& $csc /nologo /target:library /platform:anycpu /optimize+ /codepage:65001 /warnaserror+ ("/out:" + $dll) @refArgs `
    (Join-Path $src 'LevelboundEnglish.cs')
if ($LASTEXITCODE -ne 0) { throw 'Kompilieren fehlgeschlagen.' }

$lines = foreach ($f in Get-ChildItem $out -File) { '{0}  {1}  {2} Byte' -f (Get-FileHash $f.FullName -Algorithm SHA256).Hash, $f.Name, $f.Length }
$lines | Set-Content (Join-Path $here 'dist\Senfdeckel-LevelboundEnglish.sha256.txt') -Encoding ASCII
$lines | ForEach-Object { Write-Host $_ }
Write-Host "Gebaut: $out (gegen BepInEx aus $($bep.name) $($bep.version), Unity aus server\)"

