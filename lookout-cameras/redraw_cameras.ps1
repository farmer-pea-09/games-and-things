$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression

function Get-Crc32([byte[]]$data) {
    $poly = [uint32]3988292384
    $table = New-Object 'UInt32[]' 256
    for ($n = 0; $n -lt 256; $n++) {
        $c = [uint32]$n
        for ($k = 0; $k -lt 8; $k++) {
            if (($c -band 1) -ne 0) { $c = [uint32]($poly -bxor ($c -shr 1)) }
            else { $c = [uint32]($c -shr 1) }
        }
        $table[$n] = $c
    }
    $crc = [uint32]4294967295
    foreach ($byte in $data) {
        $idx = [int](($crc -bxor $byte) -band 255)
        $crc = [uint32]($table[$idx] -bxor ($crc -shr 8))
    }
    return [uint32]($crc -bxor 4294967295)
}

function Get-Zlib([byte[]]$data) {
    $ms = New-Object System.IO.MemoryStream
    $deflate = New-Object System.IO.Compression.DeflateStream($ms, [System.IO.Compression.CompressionLevel]::Optimal, $true)
    $deflate.Write($data, 0, $data.Length)
    $deflate.Dispose()
    $compressed = $ms.ToArray()
    $ms.Dispose()
    $a = [uint32]1
    $b = [uint32]0
    foreach ($byte in $data) { $a = ($a + $byte) % 65521; $b = ($b + $a) % 65521 }
    $adler = ($b -shl 16) -bor $a
    $out = New-Object System.IO.MemoryStream
    $out.WriteByte(0x78); $out.WriteByte(0x9C)
    $out.Write($compressed, 0, $compressed.Length)
    $out.WriteByte([byte](($adler -shr 24) -band 255))
    $out.WriteByte([byte](($adler -shr 16) -band 255))
    $out.WriteByte([byte](($adler -shr 8) -band 255))
    $out.WriteByte([byte]($adler -band 255))
    $bytes = $out.ToArray()
    $out.Dispose()
    return $bytes
}

function Write-PngChunk($stream, [string]$tag, [byte[]]$data) {
    $tagBytes = [System.Text.Encoding]::ASCII.GetBytes($tag)
    $lenBytes = [System.BitConverter]::GetBytes([uint32]$data.Length)
    if ([System.BitConverter]::IsLittleEndian) { [Array]::Reverse($lenBytes) }
    $stream.Write($lenBytes, 0, 4)
    $stream.Write($tagBytes, 0, 4)
    if ($data.Length -gt 0) { $stream.Write($data, 0, $data.Length) }
    $crcSrc = New-Object byte[] (4 + $data.Length)
    [Array]::Copy($tagBytes, 0, $crcSrc, 0, 4)
    if ($data.Length -gt 0) { [Array]::Copy($data, 0, $crcSrc, 4, $data.Length) }
    $hashBytes = [System.BitConverter]::GetBytes([uint32](Get-Crc32 $crcSrc))
    if ([System.BitConverter]::IsLittleEndian) { [Array]::Reverse($hashBytes) }
    $stream.Write($hashBytes, 0, 4)
}

function Write-Png([string]$path, [byte[]]$pixels) {
    $w = 16; $h = 16
    $raw = New-Object System.IO.MemoryStream
    for ($y = 0; $y -lt $h; $y++) {
        $raw.WriteByte(0)
        $raw.Write($pixels, $y * $w * 4, $w * 4)
    }
    $zlib = Get-Zlib $raw.ToArray()
    $raw.Dispose()
    $fs = [System.IO.File]::Create($path)
    $sig = [byte[]](0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A)
    $fs.Write($sig, 0, 8)
    $ihdr = New-Object byte[] 13
    $wb = [System.BitConverter]::GetBytes([uint32]$w)
    $hb = [System.BitConverter]::GetBytes([uint32]$h)
    if ([System.BitConverter]::IsLittleEndian) { [Array]::Reverse($wb); [Array]::Reverse($hb) }
    [Array]::Copy($wb, 0, $ihdr, 0, 4)
    [Array]::Copy($hb, 0, $ihdr, 4, 4)
    $ihdr[8] = 8; $ihdr[9] = 6
    Write-PngChunk $fs "IHDR" $ihdr
    Write-PngChunk $fs "IDAT" $zlib
    Write-PngChunk $fs "IEND" ([byte[]]@())
    $fs.Dispose()
}

function New-Sheet { return (New-Object byte[] (16 * 16 * 4)) }
function Put($px, [int]$x, [int]$y, [byte]$r, [byte]$g, [byte]$b) {
    if ($x -lt 0 -or $y -lt 0 -or $x -gt 15 -or $y -gt 15) { return }
    $i = ($y * 16 + $x) * 4
    $px[$i] = $r; $px[$i+1] = $g; $px[$i+2] = $b; $px[$i+3] = 255
}
function Fill($px, [int]$x0, [int]$y0, [int]$x1, [int]$y1, [byte]$r, [byte]$g, [byte]$b) {
    for ($y = $y0; $y -lt $y1; $y++) { for ($x = $x0; $x -lt $x1; $x++) { Put $px $x $y $r $g $b } }
}

$out = "C:\dev\games-and-things\lookout-cameras\java-resource\assets\lookout\textures\item"

function Paint-Swatch($px, [int]$x, [byte]$r, [byte]$g, [byte]$b) { Fill $px $x 0 ($x + 2) 2 $r $g $b }

$dome = New-Sheet
Paint-Swatch $dome 0 46 53 64
Paint-Swatch $dome 2 92 103 118
Paint-Swatch $dome 4 127 139 156
Paint-Swatch $dome 6 16 18 24
Paint-Swatch $dome 8 46 200 230
Paint-Swatch $dome 10 191 239 255
Paint-Swatch $dome 12 226 59 72
Paint-Swatch $dome 14 244 251 255
Write-Png (Join-Path $out "dome_camera.png") $dome

$night = New-Sheet
Paint-Swatch $night 0 40 50 44
Paint-Swatch $night 2 78 96 84
Paint-Swatch $night 4 109 138 116
Paint-Swatch $night 6 14 18 16
Paint-Swatch $night 8 61 204 106
Paint-Swatch $night 10 216 255 208
Paint-Swatch $night 12 240 224 96
Paint-Swatch $night 14 244 255 244
Write-Png (Join-Path $out "night_camera.png") $night

$spy = New-Sheet
Paint-Swatch $spy 0 28 30 36
Paint-Swatch $spy 2 58 62 72
Paint-Swatch $spy 4 28 30 36
Paint-Swatch $spy 6 12 13 16
Paint-Swatch $spy 8 224 36 50
Paint-Swatch $spy 10 255 208 212
Paint-Swatch $spy 12 224 36 50
Paint-Swatch $spy 14 255 240 240
Write-Png (Join-Path $out "spy_camera.png") $spy

$tab = New-Sheet
Fill $tab 0 0 16 16 18 28 48
Fill $tab 1 1 15 13 42 132 214
Fill $tab 3 3 7 7 230 246 255
Fill $tab 8 4 13 6 18 40 70
Fill $tab 8 7 13 9 18 40 70
Fill $tab 7 11 9 13 70 220 110
Fill $tab 0 13 16 16 28 36 52
Write-Png (Join-Path $out "tablet.png") $tab

$block = New-Sheet
Paint-Swatch $block 0 18 18 20
Paint-Swatch $block 2 138 134 128
Paint-Swatch $block 4 92 89 84
Paint-Swatch $block 6 70 210 230
Write-Png (Join-Path $out "block_camera.png") $block

$plush = New-Sheet
Paint-Swatch $plush 0 240 216 176
Paint-Swatch $plush 2 138 90 50
Paint-Swatch $plush 4 20 16 14
Paint-Swatch $plush 6 224 112 144
Paint-Swatch $plush 8 196 152 104
Write-Png (Join-Path $out "plush_camera.png") $plush

$mob = New-Sheet
Paint-Swatch $mob 0 60 154 69
Paint-Swatch $mob 2 30 90 40
Paint-Swatch $mob 4 16 20 16
Paint-Swatch $mob 6 232 240 228
Write-Png (Join-Path $out "mob_camera.png") $mob

$thermal = New-Sheet
Paint-Swatch $thermal 0 26 18 24
Paint-Swatch $thermal 2 58 48 56
Paint-Swatch $thermal 4 255 106 32
Paint-Swatch $thermal 6 208 32 48
Paint-Swatch $thermal 8 255 208 160
Write-Png (Join-Path $out "thermal_camera.png") $thermal
Write-Output "drew cameras"
