$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "MiniCreeper.bbmodel"
$j = Get-Content -LiteralPath $src -Raw | ConvertFrom-Json
$root = $PSScriptRoot
$texDir = Join-Path $root "java-resource\assets\lookout\textures\item"
$modelDir = Join-Path $root "java-resource\assets\lookout\models\item"
$itemDir = Join-Path $root "java-resource\assets\lookout\items"
New-Item -ItemType Directory -Force -Path $texDir, $modelDir, $itemDir | Out-Null
$inv = [Globalization.CultureInfo]::InvariantCulture
function N([double]$n) { return [string]::Format($inv, "{0:0.####}", $n) }
function Widen([double]$a, [double]$b) {
  if ([Math]::Abs($a - $b) -lt 0.0001) { return @($a, ($a + 0.05)) }
  return @($a, $b)
}
function Clamp([double]$n) {
  if ($n -lt -16) { return -16 }
  if ($n -gt 32) { return 32 }
  return $n
}
$utf8 = New-Object System.Text.UTF8Encoding $false
$widthById = @{}
foreach ($t in @($j.textures)) {
  $id = [int]$t.id
  $widthById[$id] = ([double]$t.width / 16.0)
  $b64 = [string]$t.source
  $comma = $b64.IndexOf(",")
  if ($comma -ge 0) { $b64 = $b64.Substring($comma + 1) }
  [IO.File]::WriteAllBytes((Join-Path $texDir "mini_creeper_$id.png"), [Convert]::FromBase64String($b64))
}
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("{")
[void]$sb.AppendLine('  "credit": "Mini Creeper",')
[void]$sb.AppendLine("  ""textures"": {")
$ids = @($widthById.Keys | Sort-Object)
foreach ($id in $ids) {
  [void]$sb.AppendLine(('    "t{0}": "lookout:item/mini_creeper_{0}",' -f $id))
}
[void]$sb.AppendLine('    "particle": "lookout:item/mini_creeper_0"')
[void]$sb.AppendLine("  },")
[void]$sb.AppendLine('  "elements": [')
$index = 0
$maxUv = 0.0
foreach ($el in @($j.elements)) {
  $f = @((Clamp ([double]$el.from[0])), (Clamp ([double]$el.from[1])), (Clamp ([double]$el.from[2])))
  $t = @((Clamp ([double]$el.to[0])), (Clamp ([double]$el.to[1])), (Clamp ([double]$el.to[2])))
  for ($a = 0; $a -lt 3; $a++) {
    if ($f[$a] -gt $t[$a]) { $swap = $f[$a]; $f[$a] = $t[$a]; $t[$a] = $swap }
    if ([Math]::Abs($f[$a] - $t[$a]) -lt 0.0001) { $t[$a] = $f[$a] + 0.05 }
  }
  $rx = 0.0; $ry = 0.0; $rz = 0.0
  if ($el.rotation) {
    $rx = [double]$el.rotation[0]
    $ry = [double]$el.rotation[1]
    $rz = [double]$el.rotation[2]
  }
  $ox = ($f[0] + $t[0]) / 2.0
  $oy = ($f[1] + $t[1]) / 2.0
  $oz = ($f[2] + $t[2]) / 2.0
  if ($el.origin) {
    $ox = [double]$el.origin[0]
    $oy = [double]$el.origin[1]
    $oz = [double]$el.origin[2]
  }
  if ($index -gt 0) { [void]$sb.AppendLine(",") }
  [void]$sb.AppendLine("    {")
  [void]$sb.AppendLine(('      "from": [{0}, {1}, {2}],' -f (N $f[0]), (N $f[1]), (N $f[2])))
  [void]$sb.AppendLine(('      "to": [{0}, {1}, {2}],' -f (N $t[0]), (N $t[1]), (N $t[2])))
  if ([Math]::Abs($rx) -gt 0.01 -or [Math]::Abs($ry) -gt 0.01 -or [Math]::Abs($rz) -gt 0.01) {
    $axes = 0
    if ([Math]::Abs($rx) -gt 0.01) { $axes++ }
    if ([Math]::Abs($ry) -gt 0.01) { $axes++ }
    if ([Math]::Abs($rz) -gt 0.01) { $axes++ }
    if ($axes -eq 1) {
      $axis = "x"; $angle = $rx
      if ([Math]::Abs($ry) -gt 0.01) { $axis = "y"; $angle = $ry }
      if ([Math]::Abs($rz) -gt 0.01) { $axis = "z"; $angle = $rz }
      [void]$sb.AppendLine(('      "rotation": {{"angle": {0}, "axis": "{1}", "origin": [{2}, {3}, {4}]}},' -f (N $angle), $axis, (N $ox), (N $oy), (N $oz)))
    } else {
      [void]$sb.AppendLine(('      "rotation": {{"x": {0}, "y": {1}, "z": {2}, "origin": [{3}, {4}, {5}]}},' -f (N $rx), (N $ry), (N $rz), (N $ox), (N $oy), (N $oz)))
    }
  }
  [void]$sb.AppendLine('      "faces": {')
  $order = @("north","east","south","west","up","down")
  for ($fi = 0; $fi -lt $order.Count; $fi++) {
    $name = $order[$fi]
    $face = $el.faces.$name
    $slot = 0
    if ($null -ne $face.texture -and "$($face.texture)" -ne "") { $slot = [int]$face.texture }
    $div = 2.0
    if ($widthById.ContainsKey($slot) -and [double]$widthById[$slot] -gt 0) { $div = [double]$widthById[$slot] }
    $u = Widen ($face.uv[0] / $div) ($face.uv[2] / $div)
    $v = Widen ($face.uv[1] / $div) ($face.uv[3] / $div)
    foreach ($n in @($u[0], $u[1], $v[0], $v[1])) { if ([Math]::Abs($n) -gt $maxUv) { $maxUv = [Math]::Abs($n) } }
    $extra = ""
    if ($face.rotation -and [int]$face.rotation -ne 0) { $extra = (", ""rotation"": {0}" -f [int]$face.rotation) }
    $comma = ""
    if ($fi -lt $order.Count - 1) { $comma = "," }
    [void]$sb.AppendLine(('        "{0}": {{"uv": [{1}, {2}, {3}, {4}], "texture": "#t{5}"{6}}}{7}' -f $name, (N $u[0]), (N $v[0]), (N $u[1]), (N $v[1]), $slot, $extra, $comma))
  }
  [void]$sb.AppendLine("      }")
  [void]$sb.Append("    }")
  $index++
}
[void]$sb.AppendLine("")
[void]$sb.AppendLine("  ],")
[void]$sb.AppendLine('  "display": {')
[void]$sb.AppendLine('    "gui": {"rotation": [30, 225, 0], "translation": [0, 0, 0], "scale": [0.7, 0.7, 0.7]},')
[void]$sb.AppendLine('    "ground": {"rotation": [0, 0, 0], "translation": [0, 3, 0], "scale": [0.5, 0.5, 0.5]},')
[void]$sb.AppendLine('    "fixed": {"rotation": [0, 0, 0], "translation": [0, 8, 0], "scale": [1, 1, 1]},')
[void]$sb.AppendLine('    "thirdperson_righthand": {"rotation": [75, 45, 0], "translation": [0, 2.5, 0], "scale": [0.4, 0.4, 0.4]},')
[void]$sb.AppendLine('    "thirdperson_lefthand": {"rotation": [75, 45, 0], "translation": [0, 2.5, 0], "scale": [0.4, 0.4, 0.4]},')
[void]$sb.AppendLine('    "firstperson_righthand": {"rotation": [0, 45, 0], "translation": [0, 3, 0], "scale": [0.4, 0.4, 0.4]},')
[void]$sb.AppendLine('    "firstperson_lefthand": {"rotation": [0, 225, 0], "translation": [0, 3, 0], "scale": [0.4, 0.4, 0.4]}')
[void]$sb.AppendLine("  }")
[void]$sb.AppendLine("}")
$modelPath = Join-Path $modelDir "mini_creeper.json"
[IO.File]::WriteAllText($modelPath, $sb.ToString(), $utf8)
$item = "{`r`n  `"model`": {`r`n    `"type`": `"minecraft:model`",`r`n    `"model`": `"lookout:item/mini_creeper`"`r`n  }`r`n}`r`n"
[IO.File]::WriteAllText((Join-Path $itemDir "mini_creeper.json"), $item, $utf8)
$head = [IO.File]::ReadAllBytes($modelPath)[0]
Write-Output ("mini creeper start {0:X2} cubes {1} maxuv {2}" -f $head, $index, (N $maxUv))
