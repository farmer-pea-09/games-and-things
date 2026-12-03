$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing
$utf8 = New-Object System.Text.UTF8Encoding $false
$tex = Join-Path $PSScriptRoot "java-resource\assets\lookout\textures\item"
$model = Join-Path $PSScriptRoot "java-resource\assets\lookout\models\item"
$item = Join-Path $PSScriptRoot "java-resource\assets\lookout\items"
function Argb([int]$r, [int]$g, [int]$b) { [System.Drawing.Color]::FromArgb(255, $r, $g, $b) }
function Mix($a, $b, [double]$t) {
  $r = [int]($a.R + ($b.R - $a.R) * $t)
  $g = [int]($a.G + ($b.G - $a.G) * $t)
  $bl = [int]($a.B + ($b.B - $a.B) * $t)
  Argb $r $g $bl
}
function New-Sheet() { New-Object System.Drawing.Bitmap 64, 64 }
function Save-Sheet($bmp, [string]$name) {
  $path = Join-Path $tex ($name + ".png")
  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}
function Fill-Rect($bmp, [int]$x, [int]$y, [int]$w, [int]$h, $c) {
  for ($yy = $y; $yy -lt ($y + $h); $yy++) {
    for ($xx = $x; $xx -lt ($x + $w); $xx++) { $bmp.SetPixel($xx, $yy, $c) }
  }
}
function Draw-Housing($bmp, [int]$ox, [int]$oy, $base, $edge, $stripe) {
  Fill-Rect $bmp $ox $oy 32 32 $base
  Fill-Rect $bmp $ox $oy 32 5 $edge
  Fill-Rect $bmp $ox ($oy + 28) 32 4 (Mix $base (Argb 0 0 0) 0.45)
  Fill-Rect $bmp $ox $oy 2 32 $edge
  Fill-Rect $bmp ($ox + 30) $oy 2 32 (Mix $base (Argb 0 0 0) 0.35)
  Fill-Rect $bmp $ox ($oy + 22) 32 2 $stripe
}
function Draw-Lens($bmp, [int]$ox, [int]$oy, $hot, $mid, $rim) {
  $dark = Argb 6 10 18
  for ($y = 0; $y -lt 32; $y++) {
    for ($x = 0; $x -lt 32; $x++) {
      $dx = ($x - 15.5) / 15.5
      $dy = ($y - 15.5) / 15.5
      $d = [Math]::Sqrt($dx * $dx + $dy * $dy)
      if ($d -gt 1) { $bmp.SetPixel($ox + $x, $oy + $y, $dark); continue }
      $c = $rim
      if ($d -lt 0.82) { $c = Mix $rim $mid (($d) / 0.82) }
      if ($d -lt 0.55) { $c = Mix $mid $hot (1 - ($d / 0.55)) }
      if ($d -gt 0.86) { $c = Mix $rim (Argb 220 245 255) 0.55 }
      $bmp.SetPixel($ox + $x, $oy + $y, $c)
    }
  }
  Fill-Rect $bmp ($ox + 8) ($oy + 7) 4 2 (Argb 255 255 255)
}
function Draw-Glow($bmp, [int]$ox, [int]$oy, $core, $edge) {
  for ($y = 0; $y -lt 32; $y++) {
    for ($x = 0; $x -lt 32; $x++) {
      $dx = ($x - 15.5) / 15.5
      $dy = ($y - 15.5) / 15.5
      $d = [Math]::Min(1, [Math]::Sqrt($dx * $dx + $dy * $dy))
      $bmp.SetPixel($ox + $x, $oy + $y, (Mix $core $edge $d))
    }
  }
}
function Draw-Metal($bmp, [int]$ox, [int]$oy, $base) {
  Fill-Rect $bmp $ox $oy 32 32 $base
  for ($y = 0; $y -lt 32; $y += 4) { Fill-Rect $bmp $ox ($oy + $y) 32 1 (Mix $base (Argb 255 255 255) 0.14) }
}
function Draw-Wheel($bmp, [int]$ox, [int]$oy) {
  $tire = Argb 18 18 22
  $rim = Argb 196 206 220
  $hub = Argb 90 210 230
  for ($y = 0; $y -lt 32; $y++) {
    for ($x = 0; $x -lt 32; $x++) {
      $dx = ($x - 15.5) / 15.5
      $dy = ($y - 15.5) / 15.5
      $d = [Math]::Sqrt($dx * $dx + $dy * $dy)
      $c = Argb 10 12 16
      if ($d -lt 1) { $c = $tire }
      if ($d -lt 0.62) { $c = $rim }
      if ($d -lt 0.28) { $c = $hub }
      $bmp.SetPixel($ox + $x, $oy + $y, $c)
    }
  }
}
function Draw-Feeds($bmp, [int]$ox, [int]$oy) {
  $panes = @(
    (Argb 86 196 255),
    (Argb 255 92 168),
    (Argb 255 176 64),
    (Argb 112 230 150)
  )
  Fill-Rect $bmp $ox $oy 32 32 (Argb 8 10 18)
  for ($i = 0; $i -lt 4; $i++) {
    $px = $ox + 2 + (($i % 2) * 15)
    $py = $oy + 2 + ([Math]::Floor($i / 2) * 15)
    Fill-Rect $bmp $px $py 13 13 $panes[$i]
    Fill-Rect $bmp $px ($py + 8) 13 5 (Mix $panes[$i] (Argb 8 10 18) 0.45)
    $bmp.SetPixel($px + 2, $py + 2, (Argb 255 255 255))
  }
  Fill-Rect $bmp ($ox + 2) ($oy + 2) 8 3 (Argb 255 45 110)
}
function Draw-Desktop($bmp, [int]$ox, [int]$oy) {
  Fill-Rect $bmp $ox $oy 32 32 (Argb 18 22 40)
  Fill-Rect $bmp $ox ($oy + 26) 32 6 (Argb 10 12 20)
  Fill-Rect $bmp ($ox + 2) ($oy + 3) 18 16 (Argb 70 190 255)
  Fill-Rect $bmp ($ox + 2) ($oy + 15) 18 4 (Mix (Argb 70 190 255) (Argb 8 10 18) 0.4)
  Fill-Rect $bmp ($ox + 22) ($oy + 3) 8 8 (Argb 255 90 160)
  Fill-Rect $bmp ($ox + 22) ($oy + 13) 8 8 (Argb 255 196 70)
  Fill-Rect $bmp ($ox + 4) ($oy + 28) 6 2 (Argb 120 255 220)
  Fill-Rect $bmp ($ox + 12) ($oy + 28) 6 2 (Argb 255 90 160)
  Fill-Rect $bmp ($ox + 20) ($oy + 28) 6 2 (Argb 255 210 80)
}
function Draw-Tablet($bmp) {
  Fill-Rect $bmp 0 0 64 64 (Argb 8 10 16)
  Fill-Rect $bmp 4 4 56 56 (Argb 16 20 36)
  Fill-Rect $bmp 4 4 56 8 (Argb 22 16 36)
  Fill-Rect $bmp 8 6 4 4 (Argb 255 40 100)
  Fill-Rect $bmp 16 6 18 4 (Argb 255 70 120)
  Fill-Rect $bmp 8 16 48 24 (Argb 40 170 255)
  Fill-Rect $bmp 8 32 48 8 (Mix (Argb 40 170 255) (Argb 8 10 18) 0.5)
  Fill-Rect $bmp 10 18 10 6 (Argb 255 255 255)
  Fill-Rect $bmp 8 44 10 10 (Argb 90 230 255)
  Fill-Rect $bmp 20 44 10 10 (Argb 255 90 160)
  Fill-Rect $bmp 32 44 10 10 (Argb 255 200 70)
  Fill-Rect $bmp 44 44 10 10 (Argb 120 255 170)
}
function Paint-Gear([string]$name, $base, $edge, $stripe, $hot, $mid, $rim, [string]$glowMode) {
  $bmp = New-Sheet
  Draw-Housing $bmp 0 0 $base $edge $stripe
  Draw-Lens $bmp 32 0 $hot $mid $rim
  if ($glowMode -eq "wheel") { Draw-Wheel $bmp 32 32 } else { Draw-Metal $bmp 32 32 (Mix $base (Argb 180 190 210) 0.25) }
  if ($glowMode -eq "feed") { Draw-Feeds $bmp 32 0 }
  elseif ($glowMode -eq "desk") { Draw-Desktop $bmp 32 0 }
  $core = $stripe
  if ($glowMode -eq "pink") { $core = Argb 255 70 140 }
  if ($glowMode -eq "warm") { $core = Argb 255 214 120 }
  Draw-Glow $bmp 0 32 $core (Mix $core (Argb 255 255 255) 0.65)
  Save-Sheet $bmp $name
}
$ink = Argb 28 32 48
$edge = Argb 78 92 130
Paint-Gear "dome_camera" $ink $edge (Argb 70 220 255) (Argb 230 255 255) (Argb 40 190 255) (Argb 8 40 70) "cyan"
Paint-Gear "night_camera" (Argb 16 28 22) (Argb 70 120 90) (Argb 150 255 120) (Argb 230 255 190) (Argb 80 220 90) (Argb 10 40 20) "warm"
Paint-Gear "spy_camera" (Argb 12 12 16) (Argb 60 60 78) (Argb 255 50 80) (Argb 255 180 190) (Argb 180 30 50) (Argb 40 8 14) "pink"
Paint-Gear "thermal_camera" (Argb 42 24 18) (Argb 120 70 40) (Argb 255 140 40) (Argb 255 240 180) (Argb 255 120 30) (Argb 80 24 10) "warm"
Paint-Gear "block_camera" (Argb 78 80 86) (Argb 150 154 164) (Argb 255 70 70) (Argb 255 220 220) (Argb 200 40 40) (Argb 50 16 16) "pink"
Paint-Gear "mob_camera" (Argb 40 110 48) (Argb 120 200 90) (Argb 180 255 120) (Argb 230 255 200) (Argb 80 200 70) (Argb 16 50 20) "warm"
Paint-Gear "plush_camera" (Argb 232 120 168) (Argb 255 190 214) (Argb 90 200 255) (Argb 255 255 255) (Argb 120 210 255) (Argb 40 80 120) "cyan"
Paint-Gear "security" (Argb 20 24 36) $edge (Argb 255 60 130) (Argb 255 255 255) (Argb 80 180 255) (Argb 10 20 40) "feed"
Paint-Gear "studio_pc" (Argb 22 26 40) $edge (Argb 120 255 230) (Argb 255 255 255) (Argb 70 190 255) (Argb 10 16 32) "desk"
Paint-Gear "ring_light" (Argb 24 26 34) (Argb 90 96 112) (Argb 230 250 255) (Argb 255 255 255) (Argb 180 240 255) (Argb 40 80 100) "cyan"
Paint-Gear "desk_mic" (Argb 24 24 30) (Argb 80 80 96) (Argb 255 70 140) (Argb 255 180 210) (Argb 200 40 90) (Argb 40 10 24) "pink"
Paint-Gear "city_car" (Argb 18 28 48) (Argb 70 130 190) (Argb 120 230 255) (Argb 210 245 255) (Argb 70 160 220) (Argb 10 24 40) "wheel"
Paint-Gear "sky_hopper" (Argb 28 22 48) (Argb 120 90 180) (Argb 255 90 170) (Argb 220 245 255) (Argb 90 180 255) (Argb 16 20 40) "cyan"
$tab = New-Sheet
Draw-Tablet $tab
Save-Sheet $tab "tablet"

function Faces([string]$uv) {
  "        `"north`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"south`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"east`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"west`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"up`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"down`": {`"uv`": [$uv], `"texture`": `"#0`"}"
}
$H = "0, 0, 8, 8"
$S = "8, 0, 16, 8"
$G = "0, 8, 8, 16"
$M = "8, 8, 16, 16"
$display = @'
  "display": {
    "thirdperson_righthand": {"rotation": [70, 35, 0], "translation": [0, 2.5, 0.5], "scale": [0.45, 0.45, 0.45]},
    "thirdperson_lefthand": {"rotation": [70, 35, 0], "translation": [0, 2.5, 0.5], "scale": [0.45, 0.45, 0.45]},
    "firstperson_righthand": {"rotation": [0, 150, 0], "translation": [0, 2, 0], "scale": [0.6, 0.6, 0.6]},
    "firstperson_lefthand": {"rotation": [0, 210, 0], "translation": [0, 2, 0], "scale": [0.6, 0.6, 0.6]},
    "ground": {"translation": [0, 3, 0], "scale": [0.4, 0.4, 0.4]},
    "gui": {"rotation": [28, 220, 0], "translation": [0, -1, 0], "scale": [0.9, 0.9, 0.9]},
    "head": {"translation": [0, 11, 0]},
    "fixed": {"rotation": [0, 180, 0], "translation": [0, 1, 0], "scale": [0.95, 0.95, 0.95]}
  },
  "gui_light": "front"
'@
function Save-Model([string]$name, [string]$body) {
  $path = Join-Path $model ($name + ".json")
  [System.IO.File]::WriteAllText($path, $body.Trim() + "`n", $utf8)
}
function Save-Item([string]$name) {
  $body = "{`n  `"model`": {`n    `"type`": `"minecraft:model`",`n    `"model`": `"lookout:item/$name`"`n  }`n}`n"
  [System.IO.File]::WriteAllText((Join-Path $item ($name + ".json")), $body, $utf8)
}
function Cam-Model([string]$texName) {
  $fh = Faces $H
  $fs = Faces $S
  $fg = Faces $G
@"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/$texName", "particle": "lookout:item/$texName"},
  "elements": [
    {"from": [3, 0, 4], "to": [13, 2, 12], "faces": {$fh}},
    {"from": [6.5, 2, 6.5], "to": [9.5, 5.5, 9.5], "faces": {$fh}},
    {"from": [4, 5.2, 5], "to": [12, 12.2, 12], "faces": {$fh}},
    {"from": [5, 6.4, 3.1], "to": [11, 11.4, 5.2], "shade": false, "faces": {$fs}},
    {"from": [4.2, 5.6, 2.5], "to": [11.8, 6.3, 3.3], "shade": false, "faces": {$fg}},
    {"from": [4.2, 11.5, 2.5], "to": [11.8, 12.2, 3.3], "shade": false, "faces": {$fg}},
    {"from": [4.2, 6.3, 2.5], "to": [4.9, 11.5, 3.3], "shade": false, "faces": {$fg}},
    {"from": [11.1, 6.3, 2.5], "to": [11.8, 11.5, 3.3], "shade": false, "faces": {$fg}},
    {"from": [11.5, 10.4, 4.4], "to": [12.6, 11.5, 5.5], "shade": false, "faces": {$fg}}
  ],
$display
}
"@
}
foreach ($n in @("dome_camera","night_camera","spy_camera","thermal_camera","mob_camera")) {
  Save-Model $n (Cam-Model $n)
}
$fh = Faces $H
$fs = Faces $S
$fg = Faces $G
$fm = Faces $M
Save-Model "block_camera" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/block_camera", "particle": "lookout:item/block_camera"},
  "elements": [
    {"from": [3, 0, 3], "to": [13, 12, 13], "faces": {$fh}},
    {"from": [5, 4, 1.8], "to": [11, 9, 3.2], "shade": false, "faces": {$fs}},
    {"from": [10.5, 9.5, 2.6], "to": [12, 11, 4], "shade": false, "faces": {$fg}}
  ],
$display
}
"@
Save-Model "plush_camera" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/plush_camera", "particle": "lookout:item/plush_camera"},
  "elements": [
    {"from": [3, 0, 3], "to": [13, 3, 13], "faces": {$fh}},
    {"from": [4, 3, 4], "to": [12, 12, 12], "faces": {$fh}},
    {"from": [2, 6, 5], "to": [4, 9, 9], "faces": {$fh}},
    {"from": [12, 6, 5], "to": [14, 9, 9], "faces": {$fh}},
    {"from": [5.5, 6, 2.4], "to": [10.5, 10.5, 4.2], "shade": false, "faces": {$fs}},
    {"from": [6, 11.2, 6], "to": [10, 13, 10], "faces": {$fg}}
  ],
$display
}
"@
Save-Model "tablet" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/tablet", "particle": "lookout:item/tablet"},
  "elements": [
    {"from": [2, 1, 7], "to": [14, 15, 9.2], "faces": {
        "north": {"uv": [0, 0, 16, 16], "texture": "#0"},
        "south": {"uv": [0, 0, 1, 1], "texture": "#0"},
        "east": {"uv": [0, 0, 1, 1], "texture": "#0"},
        "west": {"uv": [0, 0, 1, 1], "texture": "#0"},
        "up": {"uv": [0, 0, 1, 1], "texture": "#0"},
        "down": {"uv": [0, 0, 1, 1], "texture": "#0"}
    }}
  ],
$display
}
"@
Save-Model "wall_monitor" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/security", "particle": "lookout:item/security"},
  "elements": [
    {"from": [1, 3, 7], "to": [15, 13, 9], "faces": {$fh}},
    {"from": [2, 4, 6.2], "to": [14, 12, 7.1], "shade": false, "faces": {$fs}},
    {"from": [2, 2.4, 6.6], "to": [14, 3.2, 7.4], "shade": false, "faces": {$fg}},
    {"from": [7, 0, 7.4], "to": [9, 3, 8.8], "faces": {$fm}},
    {"from": [4, 0, 6.6], "to": [12, 1, 9.4], "faces": {$fm}}
  ],
$display
}
"@
Save-Model "studio_pc" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/studio_pc", "particle": "lookout:item/studio_pc"},
  "elements": [
    {"from": [1, 3, 6], "to": [12, 12, 8], "faces": {$fh}},
    {"from": [1.6, 3.6, 5.2], "to": [11.4, 11.4, 6.1], "shade": false, "faces": {$fs}},
    {"from": [5, 1.2, 6.2], "to": [8, 3, 7.8], "faces": {$fm}},
    {"from": [3, 0, 5], "to": [10, 1.2, 9], "faces": {$fm}},
    {"from": [12.2, 0, 6], "to": [15, 6, 9], "faces": {$fh}},
    {"from": [12.6, 4.6, 5.6], "to": [14.6, 5.6, 6.1], "shade": false, "faces": {$fg}}
  ],
$display
}
"@
Save-Model "ring_light" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/ring_light", "particle": "lookout:item/ring_light"},
  "elements": [
    {"from": [6.5, 0, 6.5], "to": [9.5, 2, 9.5], "faces": {$fm}},
    {"from": [7.2, 2, 7.2], "to": [8.8, 7, 8.8], "faces": {$fh}},
    {"from": [3, 7, 6.6], "to": [13, 14, 8.4], "shade": false, "faces": {$fg}},
    {"from": [5, 8.6, 6.2], "to": [11, 12.6, 6.7], "shade": false, "faces": {$fs}}
  ],
$display
}
"@
Save-Model "desk_mic" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/desk_mic", "particle": "lookout:item/desk_mic"},
  "elements": [
    {"from": [5, 0, 5], "to": [11, 1.4, 11], "faces": {$fm}},
    {"from": [7.2, 1.4, 7.2], "to": [8.8, 8, 8.8], "faces": {$fh}},
    {"from": [8.2, 7.4, 6], "to": [9.4, 8.4, 10], "faces": {$fh}},
    {"from": [6, 6.2, 3.2], "to": [10, 10.4, 6.2], "shade": false, "faces": {$fg}}
  ],
$display
}
"@
Save-Model "city_car" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/city_car", "particle": "lookout:item/city_car"},
  "elements": [
    {"from": [1, 2, 2], "to": [15, 6, 14], "faces": {$fh}},
    {"from": [3, 6, 4], "to": [13, 9.5, 12], "faces": {$fs}},
    {"from": [1, 4.5, 1.2], "to": [15, 6.2, 2.4], "shade": false, "faces": {$fg}},
    {"from": [1, 4.5, 13.6], "to": [15, 6.2, 14.8], "shade": false, "faces": {$fg}},
    {"from": [1.2, 0.2, 2.5], "to": [4.2, 3.2, 5.5], "faces": {$fm}},
    {"from": [11.8, 0.2, 2.5], "to": [14.8, 3.2, 5.5], "faces": {$fm}},
    {"from": [1.2, 0.2, 10.5], "to": [4.2, 3.2, 13.5], "faces": {$fm}},
    {"from": [11.8, 0.2, 10.5], "to": [14.8, 3.2, 13.5], "faces": {$fm}}
  ],
$display
}
"@
Save-Model "sky_hopper" @"
{
  "credit": "Lookout Cameras",
  "textures": {"0": "lookout:item/sky_hopper", "particle": "lookout:item/sky_hopper"},
  "elements": [
    {"from": [4, 4, 4], "to": [12, 8, 13], "faces": {$fh}},
    {"from": [5, 6.2, 2.2], "to": [11, 9, 4.2], "shade": false, "faces": {$fs}},
    {"from": [6.5, 5, 13], "to": [9.5, 7, 16], "faces": {$fh}},
    {"from": [1, 8.6, 7], "to": [15, 9.4, 9], "shade": false, "faces": {$fg}},
    {"from": [7, 8.6, 1], "to": [9, 9.4, 15], "shade": false, "faces": {$fg}},
    {"from": [2, 3.2, 5], "to": [14, 4, 12], "faces": {$fm}},
    {"from": [12.2, 6.4, 6], "to": [13.4, 7.6, 7.2], "shade": false, "faces": {$fg}}
  ],
$display
}
"@
foreach ($n in @("studio_pc","ring_light","desk_mic","city_car","sky_hopper")) { Save-Item $n }
Write-Output "painted"
