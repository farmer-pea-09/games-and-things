$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "Carrot.bbmodel"
$j = Get-Content -LiteralPath $src -Raw | ConvertFrom-Json
$root = $PSScriptRoot
$texDir = Join-Path $root "java-resource\assets\lookout\textures\item"
$modelDir = Join-Path $root "java-resource\assets\lookout\models\item"
New-Item -ItemType Directory -Force -Path $texDir, $modelDir | Out-Null
$inv = [Globalization.CultureInfo]::InvariantCulture
function N([double]$n) { return [string]::Format($inv, "{0:0.####}", $n) }
function Widen([double]$a, [double]$b) {
  if ([Math]::Abs($a - $b) -lt 0.0001) { return @($a, ($a + 0.05)) }
  if ($a -le $b) { return @($a, $b) }
  return @($b, $a)
}
$utf8 = New-Object System.Text.UTF8Encoding $false
$widths = @()
$i = 0
foreach ($t in @($j.textures)) {
  $id = [string]$t.id
  $widths += ([double]$t.width / 16.0)
  $b64 = [string]$t.source
  $comma = $b64.IndexOf(",")
  if ($comma -ge 0) { $b64 = $b64.Substring($comma + 1) }
  [IO.File]::WriteAllBytes((Join-Path $texDir "carrot_$id.png"), [Convert]::FromBase64String($b64))
  $i++
}
function RotY($x, $y, $z, $ox, $oz, $deg) {
  $rad = $deg * [Math]::PI / 180.0
  $c = [Math]::Cos($rad)
  $s = [Math]::Sin($rad)
  $dx = $x - $ox
  $dz = $z - $oz
  return @(($ox + $c * $dx + $s * $dz), $y, ($oz - $s * $dx + $c * $dz))
}
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("{")
[void]$sb.AppendLine('  "credit": "My Carrot Guy",')
[void]$sb.AppendLine("  ""textures"": {")
for ($n = 0; $n -lt $widths.Count; $n++) {
  [void]$sb.AppendLine(('    "t{0}": "lookout:item/carrot_{0}",' -f $n))
}
[void]$sb.AppendLine('    "particle": "lookout:item/carrot_0"')
[void]$sb.AppendLine("  },")
[void]$sb.AppendLine('  "elements": [')
$index = 0
foreach ($el in $j.elements) {
  $f = @([double]$el.from[0], [double]$el.from[1], [double]$el.from[2])
  $t = @([double]$el.to[0], [double]$el.to[1], [double]$el.to[2])
  $faces = @{}
  foreach ($name in @("north","east","south","west","up","down")) { $faces[$name] = $el.faces.$name }
  $ry = 0.0
  if ($el.rotation) { $ry = [double]$el.rotation[1] }
  if ([Math]::Abs($ry - 90) -lt 0.1 -or [Math]::Abs($ry + 90) -lt 0.1) {
    $ox = [double]$el.origin[0]
    $oz = [double]$el.origin[2]
    $xs = @(); $ys = @(); $zs = @()
    foreach ($x in @($f[0], $t[0])) {
      foreach ($y in @($f[1], $t[1])) {
        foreach ($z in @($f[2], $t[2])) {
          $p = RotY $x $y $z $ox $oz $ry
          $xs += $p[0]; $ys += $p[1]; $zs += $p[2]
        }
      }
    }
    $f = @(($xs | Measure-Object -Minimum).Minimum, ($ys | Measure-Object -Minimum).Minimum, ($zs | Measure-Object -Minimum).Minimum)
    $t = @(($xs | Measure-Object -Maximum).Maximum, ($ys | Measure-Object -Maximum).Maximum, ($zs | Measure-Object -Maximum).Maximum)
    if ($ry -gt 0) {
      $faces["north"] = $el.faces.east
      $faces["east"] = $el.faces.south
      $faces["south"] = $el.faces.west
      $faces["west"] = $el.faces.north
    } else {
      $faces["north"] = $el.faces.west
      $faces["west"] = $el.faces.south
      $faces["south"] = $el.faces.east
      $faces["east"] = $el.faces.north
    }
  }
  for ($a = 0; $a -lt 3; $a++) {
    if ([Math]::Abs($f[$a] - $t[$a]) -lt 0.0001) { $t[$a] = $f[$a] + 0.05 }
  }
  if ($index -gt 0) { [void]$sb.AppendLine(",") }
  [void]$sb.AppendLine("    {")
  [void]$sb.AppendLine(('      "from": [{0}, {1}, {2}],' -f (N $f[0]), (N $f[1]), (N $f[2])))
  [void]$sb.AppendLine(('      "to": [{0}, {1}, {2}],' -f (N $t[0]), (N $t[1]), (N $t[2])))
  [void]$sb.AppendLine('      "faces": {')
  $order = @("north","east","south","west","up","down")
  for ($fi = 0; $fi -lt $order.Count; $fi++) {
    $name = $order[$fi]
    $face = $faces[$name]
    $slot = [int]$face.texture
    $div = [double]$widths[$slot]
    if ($div -le 0) { $div = 1 }
    $u = Widen ($face.uv[0] / $div) ($face.uv[2] / $div)
    $v = Widen ($face.uv[1] / $div) ($face.uv[3] / $div)
    $comma = ""
    if ($fi -lt $order.Count - 1) { $comma = "," }
    [void]$sb.AppendLine(('        "{0}": {{"uv": [{1}, {2}, {3}, {4}], "texture": "#t{5}"}}{6}' -f $name, (N $u[0]), (N $v[0]), (N $u[1]), (N $v[1]), $slot, $comma))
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
$modelPath = Join-Path $modelDir "dewling.json"
[IO.File]::WriteAllText($modelPath, $sb.ToString(), $utf8)
$head = [IO.File]::ReadAllBytes($modelPath)[0]
Write-Output ("dewling start {0:X2} cubes {1} textures {2}" -f $head, $index, $widths.Count)
