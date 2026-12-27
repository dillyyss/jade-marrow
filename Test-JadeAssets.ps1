# Snownee/Jade c89c81074bc55a41ee8d31644d1f901c320d2f91, src/main/resources.
# Marrow optimizes PNG and JSON on pack. Compare actual content inside the ZIP.
[CmdletBinding()]
param([string]$Layer)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = $null
$count = 0
try {
    if ($Layer) { $zip = [IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $Layer).Path) }
    foreach ($line in Get-Content (Join-Path $PSScriptRoot 'Jade-Assets.sha256')) {
        $expected, $name = $line -split '  ', 2
        $path = Join-Path $PSScriptRoot "jade_marrow/$name"
        if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $expected) { throw "Source asset mismatch $name" }
        $count++
        if (!$zip) { continue }
        $entry = $zip.GetEntry($name)
        if (!$entry) { throw "Missing packed asset $name" }
        $stream = $entry.Open()
        try {
            if ($name.EndsWith('.png')) {
                $src = [Drawing.Bitmap]::new($path)
                try {
                    $dst = [Drawing.Bitmap]::new($stream)
                    try {
                        if ($src.Size -ne $dst.Size) { throw "Dimensions changed $name" }
                        for ($x = 0; $x -lt $src.Width; $x++) {
                            for ($y = 0; $y -lt $src.Height; $y++) {
                                if ($src.GetPixel($x,$y).ToArgb() -ne $dst.GetPixel($x,$y).ToArgb()) { throw "Pixel mismatch $name at $x,$y" }
                            }
                        }
                    } finally { $dst.Dispose() }
                } finally { $src.Dispose() }
            } elseif ($name -match '\.(json|mcmeta)$') {
                $reader = [IO.StreamReader]::new($stream)
                try { $packed = $reader.ReadToEnd() } finally { $reader.Dispose() }
                $original = [IO.File]::ReadAllText($path)
                $a = $original | ConvertFrom-Json | ConvertTo-Json -Compress -Depth 50
                $b = $packed | ConvertFrom-Json | ConvertTo-Json -Compress -Depth 50
                if ($a -cne $b) { throw "JSON mismatch $name" }
            } elseif ((Get-FileHash -InputStream $stream -Algorithm SHA256).Hash -ne $expected) {
                throw "Packed asset mismatch $name"
            }
        } finally { $stream.Dispose() }
    }
    if ($count -ne 74) { throw "Expected 74 pinned assets, found $count" }
    Write-Output "Verified $count pinned Jade assets"
} finally { if ($zip) { $zip.Dispose() } }
