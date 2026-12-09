$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "SnowMan.bbmodel"
$j = Get-Content -LiteralPath $src -Raw | ConvertFrom-Json
$root = $PSScriptRoot
$texDir = Join-Path $root "java-resource\assets\woodlend\textures\item"
$modelDir = Join-Path $root "java-resource\assets\woodlend\models\item"
$itemDir = Join-Path $root "java-resource\assets\woodlend\items"
New-Item -ItemType Directory -Force -Path $texDir, $modelDir, $itemDir | Out-Null
$inv = [Globalization.CultureInfo]::InvariantCulture
function N([double]$n) { return [string]::Format($inv, "{0:0.####}", $n) }
function Widen([double]$a, [double]$b) {
  if ([Math]::Abs($a - $b) -lt 0.0001) { return @($a, ($a + 0.05)) }
  return @($a, $b)
}
$utf8 = New-Object System.Text.UTF8Encoding $false
$widths = @()
$names = @()
foreach ($t in @($j.textures)) {
  $id = [string]$t.id
  $names += "snowman_$id"
  $widths += ([double]$t.width / 16.0)
  $b64 = [string]$t.source
  $comma = $b64.IndexOf(",")
  if ($comma -ge 0) { $b64 = $b64.Substring($comma + 1) }
  [IO.File]::WriteAllBytes((Join-Path $texDir "snowman_$id.png"), [Convert]::FromBase64String($b64))
}
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("{")
[void]$sb.AppendLine('  "credit": "SnowMan",')
[void]$sb.AppendLine("  ""textures"": {")
for ($n = 0; $n -lt $names.Count; $n++) {
  [void]$sb.AppendLine(('    "t{0}": "woodlend:item/{1}",' -f $n, $names[$n]))
}
[void]$sb.AppendLine(('    "particle": "woodlend:item/{0}"' -f $names[0]))
[void]$sb.AppendLine("  },")
[void]$sb.AppendLine('  "elements": [')
$index = 0
foreach ($el in $j.elements) {
  $f = @([double]$el.from[0], [double]$el.from[1], [double]$el.from[2])
  $t = @([double]$el.to[0], [double]$el.to[1], [double]$el.to[2])
  for ($a = 0; $a -lt 3; $a++) {
    if ([Math]::Abs($f[$a] - $t[$a]) -lt 0.0001) { $t[$a] = $f[$a] + 0.05 }
    if ($f[$a] -lt -16) { $f[$a] = -16 }
    if ($t[$a] -gt 32) { $t[$a] = 32 }
  }
  $order = @("north","east","south","west","up","down")
  $faceLines = New-Object System.Collections.Generic.List[string]
  foreach ($name in $order) {
    $face = $el.faces.$name
    if (-not $face -or $null -eq $face.texture -or [string]$face.texture -eq "") { continue }
    $slot = [int]$face.texture
    $div = [double]$widths[$slot]
    if ($div -le 0) { $div = 1 }
    $u = Widen ($face.uv[0] / $div) ($face.uv[2] / $div)
    $v = Widen ($face.uv[1] / $div) ($face.uv[3] / $div)
    $faceLines.Add(('        "{0}": {{"uv": [{1}, {2}, {3}, {4}], "texture": "#t{5}"}}' -f $name, (N $u[0]), (N $v[0]), (N $u[1]), (N $v[1]), $slot))
  }
  if ($faceLines.Count -eq 0) { continue }
  $rotLine = $null
  if ($el.rotation) {
    $rx = [double]$el.rotation[0]; $ry = [double]$el.rotation[1]; $rz = [double]$el.rotation[2]
    $ox = [double]$el.origin[0]; $oy = [double]$el.origin[1]; $oz = [double]$el.origin[2]
    $axes = 0
    if ([Math]::Abs($rx) -ge 0.01) { $axes++ }
    if ([Math]::Abs($ry) -ge 0.01) { $axes++ }
    if ([Math]::Abs($rz) -ge 0.01) { $axes++ }
    if ($axes -ge 1) {
      $angle = $rx; $axis = "x"; $mag = [Math]::Abs($rx)
      if ([Math]::Abs($ry) -gt $mag) { $angle = $ry; $axis = "y"; $mag = [Math]::Abs($ry) }
      if ([Math]::Abs($rz) -gt $mag) { $angle = $rz; $axis = "z" }
      $best = 0.0; $bd = 999.0
      foreach ($v in @(-45.0, -22.5, 0.0, 22.5, 45.0)) {
        $d = [Math]::Abs($angle - $v)
        if ($d -lt $bd) { $bd = $d; $best = $v }
      }
      if ([Math]::Abs($best) -ge 0.01) {
        $rotLine = '      "rotation": {"angle": ' + (N $best) + ', "axis": "' + $axis + '", "origin": [' + (N $ox) + ', ' + (N $oy) + ', ' + (N $oz) + ']},'
      }
    }
  }
  if ($index -gt 0) { [void]$sb.AppendLine(",") }
  [void]$sb.AppendLine("    {")
  [void]$sb.AppendLine(('      "from": [{0}, {1}, {2}],' -f (N $f[0]), (N $f[1]), (N $f[2])))
  [void]$sb.AppendLine(('      "to": [{0}, {1}, {2}],' -f (N $t[0]), (N $t[1]), (N $t[2])))
  if ($rotLine) { [void]$sb.AppendLine($rotLine) }
  [void]$sb.AppendLine('      "faces": {')
  for ($fi = 0; $fi -lt $faceLines.Count; $fi++) {
    $comma = ""
    if ($fi -lt $faceLines.Count - 1) { $comma = "," }
    [void]$sb.AppendLine($faceLines[$fi] + $comma)
  }
  [void]$sb.AppendLine("      }")
  [void]$sb.Append("    }")
  $index++
}
[void]$sb.AppendLine("")
[void]$sb.AppendLine("  ],")
[void]$sb.AppendLine('  "display": {')
[void]$sb.AppendLine('    "gui": {"rotation": [30, 225, 0], "translation": [0, 0, 0], "scale": [0.55, 0.55, 0.55]},')
[void]$sb.AppendLine('    "ground": {"rotation": [0, 0, 0], "translation": [0, 3, 0], "scale": [0.4, 0.4, 0.4]},')
[void]$sb.AppendLine('    "fixed": {"rotation": [0, 0, 0], "translation": [0, 8, 0], "scale": [1, 1, 1]},')
[void]$sb.AppendLine('    "thirdperson_righthand": {"rotation": [75, 45, 0], "translation": [0, 2.5, 0], "scale": [0.35, 0.35, 0.35]},')
[void]$sb.AppendLine('    "thirdperson_lefthand": {"rotation": [75, 45, 0], "translation": [0, 2.5, 0], "scale": [0.35, 0.35, 0.35]},')
[void]$sb.AppendLine('    "firstperson_righthand": {"rotation": [0, 45, 0], "translation": [0, 3, 0], "scale": [0.35, 0.35, 0.35]},')
[void]$sb.AppendLine('    "firstperson_lefthand": {"rotation": [0, 225, 0], "translation": [0, 3, 0], "scale": [0.35, 0.35, 0.35]}')
[void]$sb.AppendLine("  }")
[void]$sb.AppendLine("}")
$modelPath = Join-Path $modelDir "snowman.json"
[IO.File]::WriteAllText($modelPath, $sb.ToString(), $utf8)
$item = "{`r`n  `"model`": {`r`n    `"type`": `"minecraft:model`",`r`n    `"model`": `"woodlend:item/snowman`"`r`n  }`r`n}`r`n"
[IO.File]::WriteAllText((Join-Path $itemDir "snowman.json"), $item, $utf8)
$head = [IO.File]::ReadAllBytes($modelPath)[0]
Write-Output ("snowman model start {0} cubes {1}" -f $head, $index)
