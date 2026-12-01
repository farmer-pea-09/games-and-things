$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path

function New-Canvas([int]$w, [int]$h, [byte]$r, [byte]$g, [byte]$b, [byte]$a) {
    $pixels = New-Object byte[] ($w * $h * 4)
    for ($i = 0; $i -lt $pixels.Length; $i += 4) {
        $pixels[$i] = $r
        $pixels[$i + 1] = $g
        $pixels[$i + 2] = $b
        $pixels[$i + 3] = $a
    }
    return $pixels
}

function Set-Pixel($pixels, [int]$w, [int]$h, [int]$x, [int]$y, [byte]$r, [byte]$g, [byte]$b, [byte]$a) {
    if ($x -lt 0 -or $y -lt 0 -or $x -ge $w -or $y -ge $h) { return }
    $i = ($y * $w + $x) * 4
    $pixels[$i] = $r
    $pixels[$i + 1] = $g
    $pixels[$i + 2] = $b
    $pixels[$i + 3] = $a
}

function Fill-Rect($pixels, [int]$w, [int]$h, [int]$x0, [int]$y0, [int]$x1, [int]$y1, [byte]$r, [byte]$g, [byte]$b, [byte]$a) {
    for ($y = $y0; $y -lt $y1; $y++) {
        for ($x = $x0; $x -lt $x1; $x++) {
            Set-Pixel $pixels $w $h $x $y $r $g $b $a
        }
    }
}

function Fill-Circle($pixels, [int]$w, [int]$h, [int]$cx, [int]$cy, [int]$radius, [byte]$r, [byte]$g, [byte]$b, [byte]$a) {
    for ($y = $cy - $radius; $y -le $cy + $radius; $y++) {
        for ($x = $cx - $radius; $x -le $cx + $radius; $x++) {
            if ((($x - $cx) * ($x - $cx) + ($y - $cy) * ($y - $cy)) -le ($radius * $radius)) {
                Set-Pixel $pixels $w $h $x $y $r $g $b $a
            }
        }
    }
}

function Get-Adler32([byte[]]$data) {
    [uint32]$a = 1
    [uint32]$b = 0
    foreach ($byte in $data) {
        $a = ($a + $byte) % 65521
        $b = ($b + $a) % 65521
    }
    return ($b -shl 16) -bor $a
}

function Get-Zlib([byte[]]$data) {
    $ms = New-Object System.IO.MemoryStream
    $deflate = New-Object System.IO.Compression.DeflateStream($ms, [System.IO.Compression.CompressionLevel]::Optimal, $true)
    $deflate.Write($data, 0, $data.Length)
    $deflate.Dispose()
    $compressed = $ms.ToArray()
    $ms.Dispose()
    $adler = Get-Adler32 $data
    $out = New-Object System.IO.MemoryStream
    $out.WriteByte(0x78)
    $out.WriteByte(0x9C)
    $out.Write($compressed, 0, $compressed.Length)
    $out.WriteByte([byte](($adler -shr 24) -band 255))
    $out.WriteByte([byte](($adler -shr 16) -band 255))
    $out.WriteByte([byte](($adler -shr 8) -band 255))
    $out.WriteByte([byte]($adler -band 255))
    $bytes = $out.ToArray()
    $out.Dispose()
    return $bytes
}

function Write-Png([string]$path, [int]$w, [int]$h, [byte[]]$pixels) {
    $raw = New-Object System.IO.MemoryStream
    for ($y = 0; $y -lt $h; $y++) {
        $raw.WriteByte(0)
        $start = $y * $w * 4
        $raw.Write($pixels, $start, $w * 4)
    }
    $zlib = Get-Zlib $raw.ToArray()
    $raw.Dispose()

    function Write-Chunk($stream, [string]$tag, [byte[]]$data) {
        $tagBytes = [System.Text.Encoding]::ASCII.GetBytes($tag)
        $len = [System.BitConverter]::GetBytes([uint32]$data.Length)
        if ([System.BitConverter]::IsLittleEndian) { [Array]::Reverse($len) }
        $stream.Write($len, 0, 4)
        $stream.Write($tagBytes, 0, 4)
        if ($data.Length -gt 0) { $stream.Write($data, 0, $data.Length) }
        $crcSource = New-Object byte[] ($tagBytes.Length + $data.Length)
        [Array]::Copy($tagBytes, 0, $crcSource, 0, $tagBytes.Length)
        if ($data.Length -gt 0) { [Array]::Copy($data, 0, $crcSource, $tagBytes.Length, $data.Length) }
        $crc = [uint32][System.IO.Hashing.Crc32]::HashToUInt32($crcSource)
    }

    $dir = Split-Path $path
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    $fs = [System.IO.File]::Create($path)
    $sig = [byte[]](0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A)
    $fs.Write($sig, 0, $sig.Length)

    $ihdr = New-Object byte[] 13
    $wb = [System.BitConverter]::GetBytes([uint32]$w)
    $hb = [System.BitConverter]::GetBytes([uint32]$h)
    if ([System.BitConverter]::IsLittleEndian) { [Array]::Reverse($wb); [Array]::Reverse($hb) }
    [Array]::Copy($wb, 0, $ihdr, 0, 4)
    [Array]::Copy($hb, 0, $ihdr, 4, 4)
    $ihdr[8] = 8
    $ihdr[9] = 6
    Write-PngChunk $fs "IHDR" $ihdr
    Write-PngChunk $fs "IDAT" $zlib
    Write-PngChunk $fs "IEND" ([byte[]]@())
    $fs.Dispose()
}

function Write-PngChunk($stream, [string]$tag, [byte[]]$data) {
    $tagBytes = [System.Text.Encoding]::ASCII.GetBytes($tag)
    $lenBytes = [System.BitConverter]::GetBytes([uint32]$data.Length)
    if ([System.BitConverter]::IsLittleEndian) { [Array]::Reverse($lenBytes) }
    $stream.Write($lenBytes, 0, 4)
    $stream.Write($tagBytes, 0, 4)
    if ($data.Length -gt 0) { $stream.Write($data, 0, $data.Length) }
    $crc = New-Object System.IO.MemoryStream
    $crc.Write($tagBytes, 0, 4)
    if ($data.Length -gt 0) { $crc.Write($data, 0, $data.Length) }
    $crcBytes = $crc.ToArray()
    $crc.Dispose()
    $hash = Get-Crc32 $crcBytes
    $hashBytes = [System.BitConverter]::GetBytes([uint32]$hash)
    if ([System.BitConverter]::IsLittleEndian) { [Array]::Reverse($hashBytes) }
    $stream.Write($hashBytes, 0, 4)
}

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

function Clamp-Byte([int]$value) {
    if ($value -lt 0) { return [byte]0 }
    if ($value -gt 255) { return [byte]255 }
    return [byte]$value
}

function Paint-Box($pixels, [int]$width, [int]$height, [int]$u, [int]$v, [int]$bw, [int]$bh, [int]$bd, [byte]$br, [byte]$bg, [byte]$bb, [byte]$fr, [byte]$fg, [byte]$fb) {
    function Local-Fill([int]$x, [int]$y, [int]$rw, [int]$rh, [byte]$r, [byte]$g, [byte]$b) {
        Fill-Rect $pixels $width $height $x $y ($x + $rw) ($y + $rh) $r $g $b 255
    }
    Local-Fill ($u + $bd) $v $bw $bd (Clamp-Byte ($br + 18)) (Clamp-Byte ($bg + 18)) (Clamp-Byte ($bb + 18))
    Local-Fill ($u + $bd + $bw) $v $bw $bd (Clamp-Byte ($br - 28)) (Clamp-Byte ($bg - 28)) (Clamp-Byte ($bb - 28))
    Local-Fill $u ($v + $bd) $bd $bh (Clamp-Byte ($br - 8)) (Clamp-Byte ($bg - 8)) (Clamp-Byte ($bb - 8))
    Local-Fill ($u + $bd) ($v + $bd) $bw $bh $fr $fg $fb
    Local-Fill ($u + $bd + $bw) ($v + $bd) $bd $bh (Clamp-Byte ($br - 8)) (Clamp-Byte ($bg - 8)) (Clamp-Byte ($bb - 8))
    Local-Fill ($u + $bd + $bw + $bd) ($v + $bd) $bw $bh (Clamp-Byte ($br - 16)) (Clamp-Byte ($bg - 16)) (Clamp-Byte ($bb - 16))
}

function New-DomeIcon([byte]$lr, [byte]$lg, [byte]$lb) {
    $p = New-Canvas 16 16 0 0 0 0
    Fill-Rect $p 16 16 3 9 13 14 58 68 78 255
    Fill-Rect $p 16 16 4 14 12 15 32 38 46 255
    Fill-Circle $p 16 16 8 7 4 $lr $lg $lb 255
    Fill-Circle $p 16 16 8 7 2 230 245 255 255
    Set-Pixel $p 16 16 6 6 255 255 255 180
    return $p
}

function New-NightIcon {
    $p = New-DomeIcon 50 200 90
    Fill-Rect $p 16 16 7 1 9 4 40 48 40 255
    Set-Pixel $p 16 16 8 0 50 200 90 255
    return $p
}

function New-SpyIcon {
    $p = New-Canvas 16 16 0 0 0 0
    Fill-Rect $p 16 16 2 5 14 11 22 24 28 255
    Fill-Rect $p 16 16 3 4 13 12 22 24 28 255
    Fill-Circle $p 16 16 8 8 2 180 24 32 255
    Set-Pixel $p 16 16 7 7 255 80 80 255
    return $p
}

function New-TabletIcon {
    $p = New-Canvas 16 16 0 0 0 0
    Fill-Rect $p 16 16 3 1 13 15 28 34 42 255
    Fill-Rect $p 16 16 4 2 12 13 18 48 72 255
    Fill-Rect $p 16 16 4 6 12 7 48 140 170 255
    Set-Pixel $p 16 16 8 14 70 220 140 255
    return $p
}

function New-PackIcon {
    $p = New-Canvas 128 128 14 22 32 255
    for ($y = 0; $y -lt 128; $y++) {
        for ($x = 0; $x -lt 128; $x++) {
            $edge = [Math]::Min([Math]::Min($x, $y), [Math]::Min(127 - $x, 127 - $y))
            if ($edge -lt 4) { Set-Pixel $p 128 128 $x $y 8 12 18 255 }
        }
    }
    Fill-Circle $p 128 128 64 58 28 36 170 210 255
    Fill-Circle $p 128 128 64 58 16 210 245 255 255
    Fill-Circle $p 128 128 52 48 5 255 255 255 200
    Fill-Rect $p 128 128 40 84 88 104 48 58 68 255
    Fill-Rect $p 128 128 46 104 82 110 28 34 40 255
    Fill-Circle $p 128 128 96 36 8 40 190 90 255
    Fill-Circle $p 128 128 28 40 5 190 40 48 255
    return $p
}

function Save-Icon([string]$name, [byte[]]$pixels) {
    Write-Png (Join-Path $Root "java-resource\assets\lookout\textures\item\$name.png") 16 16 $pixels
    Write-Png (Join-Path $Root "bedrock\LookoutCamerasRP\textures\lookout\$name.png") 16 16 $pixels
}

function Assert-Json {
    Get-ChildItem $Root -Recurse -Filter *.json | Where-Object { $_.FullName -notmatch '\\dist\\' } | ForEach-Object {
        try {
            Get-Content $_.FullName -Raw | ConvertFrom-Json | Out-Null
        } catch {
            throw "Invalid JSON: $($_.FullName) :: $($_.Exception.Message)"
        }
    }
}

function Add-FolderZip($zip, [string]$folder, [string]$prefix) {
    Get-ChildItem $folder -Recurse -File | Sort-Object FullName | ForEach-Object {
        $rel = $_.FullName.Substring($folder.Length).TrimStart('\', '/')
        if ($prefix) { $rel = "$prefix/$rel" }
        $rel = $rel.Replace('\', '/')
        $entry = $zip.CreateEntry($rel, [System.IO.Compression.CompressionLevel]::Optimal)
        $out = $entry.Open()
        $in = [System.IO.File]::OpenRead($_.FullName)
        $in.CopyTo($out)
        $in.Dispose()
        $out.Dispose()
    }
}

function New-Zip([string]$dest, [scriptblock]$fill) {
    if (Test-Path $dest) { Remove-Item $dest -Force }
    $zip = [System.IO.Compression.ZipFile]::Open($dest, [System.IO.Compression.ZipArchiveMode]::Create)
    try { & $fill $zip }
    finally { $zip.Dispose() }
}

Save-Icon "dome_camera" (New-DomeIcon 40 190 220)
Save-Icon "night_camera" (New-NightIcon)
Save-Icon "spy_camera" (New-SpyIcon)
Save-Icon "tablet" (New-TabletIcon)

$domeRig = New-Canvas 64 32 62 72 82 255
Paint-Box $domeRig 64 32 0 0 8 5 8 62 72 82 42 52 62
Paint-Box $domeRig 64 32 0 16 6 4 6 36 176 214 80 220 245
Write-Png (Join-Path $Root "bedrock\LookoutCamerasRP\textures\lookout\dome_rig.png") 64 32 $domeRig

$nightRig = New-Canvas 64 32 48 58 52 255
Paint-Box $nightRig 64 32 0 0 8 5 8 48 58 52 30 38 34
Paint-Box $nightRig 64 32 0 16 6 4 6 46 186 84 90 230 120
Fill-Rect $nightRig 64 32 32 0 36 6 46 186 84 255
Write-Png (Join-Path $Root "bedrock\LookoutCamerasRP\textures\lookout\night_rig.png") 64 32 $nightRig

$spyRig = New-Canvas 64 32 24 26 30 255
Paint-Box $spyRig 64 32 0 0 6 3 2 24 26 30 16 18 22
Paint-Box $spyRig 64 32 0 16 2 2 1 170 28 36 255 90 90
Write-Png (Join-Path $Root "bedrock\LookoutCamerasRP\textures\lookout\spy_rig.png") 64 32 $spyRig

$icon = New-PackIcon
Write-Png (Join-Path $Root "java-resource\pack.png") 128 128 $icon
Write-Png (Join-Path $Root "java-data\pack.png") 128 128 $icon
Write-Png (Join-Path $Root "bedrock\LookoutCamerasBP\pack_icon.png") 128 128 $icon
Write-Png (Join-Path $Root "bedrock\LookoutCamerasRP\pack_icon.png") 128 128 $icon

Assert-Json

$dist = Join-Path $Root "dist"
if (-not (Test-Path $dist)) { New-Item -ItemType Directory -Path $dist | Out-Null }
$resourceZip = Join-Path $dist "Lookout-Cameras-Java-Resource-Pack.zip"
$dataZip = Join-Path $dist "Lookout-Cameras-Java-Data-Pack.zip"
$addon = Join-Path $dist "Lookout-Cameras-Bedrock.mcaddon"
$download = Join-Path $dist "Lookout-Cameras-Download.zip"

New-Zip $resourceZip { param($zip) Add-FolderZip $zip (Join-Path $Root "java-resource") "" }
New-Zip $dataZip { param($zip) Add-FolderZip $zip (Join-Path $Root "java-data") "" }
New-Zip $addon {
    param($zip)
    Add-FolderZip $zip (Join-Path $Root "bedrock\LookoutCamerasBP") "LookoutCamerasBP"
    Add-FolderZip $zip (Join-Path $Root "bedrock\LookoutCamerasRP") "LookoutCamerasRP"
}
New-Zip $download {
    param($zip)
    foreach ($file in @((Join-Path $Root "INSTALL.txt"), $resourceZip, $dataZip, $addon)) {
        $name = Split-Path $file -Leaf
        $entry = $zip.CreateEntry($name, [System.IO.Compression.CompressionLevel]::Optimal)
        $out = $entry.Open()
        $in = [System.IO.File]::OpenRead($file)
        $in.CopyTo($out)
        $in.Dispose()
        $out.Dispose()
    }
}

Get-ChildItem $dist -File | ForEach-Object { "{0}: {1} bytes" -f $_.Name, $_.Length }
