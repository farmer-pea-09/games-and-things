$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "Mushroom Dude.bbmodel"
if (-not (Test-Path -LiteralPath $src)) { throw "Missing $src" }
$j = Get-Content -LiteralPath $src -Raw | ConvertFrom-Json
$root = $PSScriptRoot
$texDir = Join-Path $root "java-resource\assets\woodlend\textures\item"
$modelDir = Join-Path $root "java-resource\assets\woodlend\models\item"
New-Item -ItemType Directory -Force -Path $texDir, $modelDir | Out-Null
$tex = $j.textures[0]
$b64 = [string]$tex.source
$b64 = $b64.Substring($b64.IndexOf(",") + 1)
[IO.File]::WriteAllBytes((Join-Path $texDir "walker.png"), [Convert]::FromBase64String($b64))

$div = [double]$tex.width / 16.0
if ($div -le 0) { $div = 1 }
$inv = [Globalization.CultureInfo]::InvariantCulture
function N([double]$n) { return [string]::Format($inv, "{0:0.####}", $n) }

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("{")
[void]$sb.AppendLine('  "credit": "Mushroom Dude",')
[void]$sb.AppendLine('  "textures": {"0": "woodlend:item/walker", "particle": "woodlend:item/walker"},')
[void]$sb.AppendLine("  ""elements"": [")
$index = 0
foreach ($el in $j.elements) {
  $f = @([double]$el.from[0], [double]$el.from[1], [double]$el.from[2])
  $t = @([double]$el.to[0], [double]$el.to[1], [double]$el.to[2])
  if ($index -gt 0) { [void]$sb.AppendLine(",") }
  [void]$sb.AppendLine("    {")
  [void]$sb.AppendLine(("      ""from"": [{0}, {1}, {2}], ""to"": [{3}, {4}, {5}]," -f (N $f[0]), (N $f[1]), (N $f[2]), (N $t[0]), (N $t[1]), (N $t[2])))
  [void]$sb.AppendLine('      "faces": {')
  $faces = @("north","east","south","west","up","down")
  for ($fi = 0; $fi -lt $faces.Count; $fi++) {
    $name = $faces[$fi]
    $uv = $el.faces.$name.uv
    $comma = ""
    if ($fi -lt $faces.Count - 1) { $comma = "," }
    $line = '        "{0}": {{"uv": [{1}, {2}, {3}, {4}], "texture": "#0"}}{5}' -f $name, (N ($uv[0] / $div)), (N ($uv[1] / $div)), (N ($uv[2] / $div)), (N ($uv[3] / $div)), $comma
    [void]$sb.AppendLine($line)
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
[IO.File]::WriteAllText((Join-Path $modelDir "walker.json"), $sb.ToString())
Write-Output ("used Mushroom Dude cubes " + $j.elements.Count + " texture " + $tex.width + "x" + $tex.height)
