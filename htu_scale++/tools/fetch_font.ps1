# fetch_font.ps1 — re-acquire the pinned Nunito Bold TTF (Windows).
#
# You should not normally need this: tools/fonts/Nunito-Bold.ttf is committed, so a
# fresh clone or a copied folder already has it. Use this only if the file is
# missing or its checksum no longer matches.
#
# Getting a static Nunito Bold is genuinely awkward. All three obvious routes fail:
#
#   1. github.com/google/fonts/ofl/nunito/static/Nunito-Bold.ttf  -> 404.
#      Nunito is distributed as a variable font now.
#   2. Nunito[wght].ttf, the variable file, parses in opentype.js as its DEFAULT
#      instance and reports itself "Nunito ExtraLight" (usWeightClass 200). Far too
#      light to read as a dimension label. opentype.js 1.3.4 cannot instance a
#      variable font at wght=700.
#   3. Asking fonts.googleapis.com with an old-IE user agent yields an EOT file,
#      which opentype.js rejects outright.
#
# What works: an Android 4 user agent makes Google serve plain TrueType.
#
# Usage:  powershell -ExecutionPolicy Bypass -File tools\fetch_font.ps1

$ErrorActionPreference = 'Stop'

$dir = Join-Path $PSScriptRoot 'fonts'
$ttf = Join-Path $dir 'Nunito-Bold.ttf'
$ofl = Join-Path $dir 'OFL.txt'
$expected = 'c4ee3c72ba7b147e5386f71fe18f7c076016c947b8956a7affcd338101f9ddcd'

$ua = 'Mozilla/5.0 (Linux; U; Android 4.0.3; en-us) AppleWebKit/534.30 ' +
      '(KHTML, like Gecko) Version/4.0 Mobile Safari/534.30'

New-Item -ItemType Directory -Force -Path $dir | Out-Null

Write-Host 'Resolving the static Bold instance...'
$css = Invoke-WebRequest -Uri 'https://fonts.googleapis.com/css2?family=Nunito:wght@700' `
    -UserAgent $ua -UseBasicParsing -TimeoutSec 60
$url = ([regex]'https://[^)]*').Match($css.Content).Value

if ([string]::IsNullOrWhiteSpace($url)) {
    Write-Error 'Could not resolve a font URL from the Google Fonts CSS response.'
}
Write-Host "  $url"

$tmp = "$ttf.tmp"
Invoke-WebRequest -Uri $url -OutFile $tmp -UserAgent $ua -UseBasicParsing -TimeoutSec 120

# Reject anything that is not TrueType before it can reach the build.
$magic = [System.IO.File]::ReadAllBytes($tmp)[0..3] |
         ForEach-Object { $_.ToString('x2') }
$magicHex = -join $magic
switch ($magicHex) {
    '00010000' { }
    '74727565' { }
    '4f54544f' { Remove-Item $tmp; Write-Error 'Got OpenType/CFF, expected TrueType.' }
    default    { Remove-Item $tmp
                 Write-Error "Unrecognised format (magic $magicHex) - likely EOT or WOFF." }
}

Move-Item -Force $tmp $ttf

if (-not (Test-Path $ofl)) {
    Write-Host 'Fetching OFL.txt...'
    Invoke-WebRequest -UseBasicParsing -TimeoutSec 60 -OutFile $ofl `
        -Uri 'https://raw.githubusercontent.com/google/fonts/main/ofl/nunito/OFL.txt'
}

$actual = (Get-FileHash $ttf -Algorithm SHA256).Hash.ToLower()
Write-Host ''
Write-Host "  file   : $ttf"
Write-Host "  bytes  : $((Get-Item $ttf).Length)"
Write-Host "  sha256 : $actual"

if ($actual -eq $expected) {
    Write-Host '  MATCHES the pinned checksum. Safe to run `rake glyphs`.'
} else {
    Write-Host ''
    Write-Warning 'Does NOT match the pinned checksum.'
    Write-Warning "  expected $expected"
    Write-Host ''
    Write-Host 'Google has re-cut the font. The glyph asset will differ, so'
    Write-Host '`rake glyphs:verify` will fail until the new checksum is recorded in'
    Write-Host 'src/htu_scale++/assets/glyphs/nunito-bold.meta.json - and the rendered'
    Write-Host 'output should be eyeballed before accepting it.'
    exit 2
}
