$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing
$root = Split-Path $PSScriptRoot -Parent
if (-not $root) { $root = "C:\dev\games-and-things" }
$lookoutRoot = Join-Path $root "lookout-cameras"
$lookoutTex = Join-Path $lookoutRoot "java-resource\assets\lookout\textures\item"
$woodTex = Join-Path $root "woodlend-walker\java-resource\assets\woodlend\textures\item"
$lookoutModel = Join-Path $lookoutRoot "java-resource\assets\lookout\models\item"
$woodModel = Join-Path $root "woodlend-walker\java-resource\assets\woodlend\models\item"
$bp = Join-Path $lookoutRoot "bedrock\LookoutCamerasBP"
$rp = Join-Path $lookoutRoot "bedrock\LookoutCamerasRP"
$utf8 = New-Object System.Text.UTF8Encoding $false
$inv = [Globalization.CultureInfo]::InvariantCulture

function JNum([double]$n) {
  $r = [Math]::Round($n, 4)
  return $r.ToString("0.####", $inv)
}

function Rotate-Point([double]$px, [double]$py, [double]$pz, [double]$ox, [double]$oy, [double]$oz, [string]$axis, [double]$angleDeg) {
  $rad = $angleDeg * [Math]::PI / 180.0
  $c = [Math]::Cos($rad)
  $s = [Math]::Sin($rad)
  $x = $px - $ox
  $y = $py - $oy
  $z = $pz - $oz
  if ($axis -eq "x") {
    $x2 = $x
    $y2 = $y * $c - $z * $s
    $z2 = $y * $s + $z * $c
  } elseif ($axis -eq "y") {
    $x2 = $x * $c + $z * $s
    $y2 = $y
    $z2 = -$x * $s + $z * $c
  } else {
    $x2 = $x * $c - $y * $s
    $y2 = $x * $s + $y * $c
    $z2 = $z
  }
  $spot = New-Object psobject
  $spot | Add-Member x ($x2 + $ox)
  $spot | Add-Member y ($y2 + $oy)
  $spot | Add-Member z ($z2 + $oz)
  return $spot
}

function Pt([double]$x, [double]$y, [double]$z) {
  $spot = New-Object psobject
  $spot | Add-Member x $x
  $spot | Add-Member y $y
  $spot | Add-Member z $z
  return $spot
}

function Face-OfNormal($n) {
  $ax = "x"
  $best = [Math]::Abs([double]$n.x)
  $sign = [double]$n.x
  if ([Math]::Abs([double]$n.y) -gt $best) { $ax = "y"; $best = [Math]::Abs([double]$n.y); $sign = [double]$n.y }
  if ([Math]::Abs([double]$n.z) -gt $best) { $ax = "z"; $sign = [double]$n.z }
  if ($ax -eq "x") { if ($sign -ge 0) { return "east" } else { return "west" } }
  if ($ax -eq "y") { if ($sign -ge 0) { return "up" } else { return "down" } }
  if ($sign -ge 0) { return "south" }
  return "north"
}

function Map-Point([double]$x, [double]$y, [double]$z, [string]$front) {
  switch ($front) {
    "east" { return (Pt $z $y (-$x)) }
    "west" { return (Pt (-$z) $y $x) }
    "south" { return (Pt (-$x) $y (-$z)) }
    default { return (Pt $x $y $z) }
  }
}

function Map-FaceName($face, $front) {
  $table = @{
    east = @{ east = "north"; west = "south"; south = "east"; north = "west"; up = "up"; down = "down" }
    west = @{ west = "north"; east = "south"; north = "east"; south = "west"; up = "up"; down = "down" }
    south = @{ south = "north"; north = "south"; east = "west"; west = "east"; up = "up"; down = "down" }
    north = @{ north = "north"; south = "south"; east = "east"; west = "west"; up = "up"; down = "down" }
  }
  return $table[$front][$face]
}

function Map-Axis($axis, $angle, $front) {
  $t = switch ($axis) {
    "x" { Map-Point 1 0 0 $front }
    "y" { Map-Point 0 1 0 $front }
    default { Map-Point 0 0 1 $front }
  }
  $ax = "x"; $sign = [double]$t.x
  if ([Math]::Abs([double]$t.y) -gt [Math]::Abs($sign)) { $ax = "y"; $sign = [double]$t.y }
  if ([Math]::Abs([double]$t.z) -gt [Math]::Abs($sign)) { $ax = "z"; $sign = [double]$t.z }
  $out = $angle
  if ($sign -lt 0) { $out = -$angle }
  return @{ axis = $ax; angle = $out }
}

function Tex-File($id) {
  if ($id -like "lookout:*") {
    $name = ($id.Substring(8) -replace "^item/", "") + ".png"
    return Join-Path $lookoutTex $name
  }
  if ($id -like "woodlend:*") {
    $name = ($id.Substring(9) -replace "^item/", "") + ".png"
    return Join-Path $woodTex $name
  }
  throw "Unknown texture $id"
}

function Bake-RightAngles([double]$x0, [double]$y0, [double]$z0, [double]$x1, [double]$y1, [double]$z1, $faces, $rotation) {
  $from = @($x0, $y0, $z0)
  $to = @($x1, $y1, $z1)
  if (-not $rotation) { return @{ from = (Pt $x0 $y0 $z0); to = (Pt $x1 $y1 $z1); faces = $faces; rotation = $null } }
  $ang = [double]$rotation.angle
  $nearest = [Math]::Round($ang / 90.0) * 90.0
  if ([Math]::Abs($ang - $nearest) -gt 0.05) {
    return @{ from = (Pt $x0 $y0 $z0); to = (Pt $x1 $y1 $z1); faces = $faces; rotation = $rotation }
  }
  while ($nearest -gt 180) { $nearest -= 360 }
  while ($nearest -lt -180) { $nearest += 360 }
  if ([Math]::Abs($nearest) -lt 0.01) {
    return @{ from = (Pt $x0 $y0 $z0); to = (Pt $x1 $y1 $z1); faces = $faces; rotation = $null }
  }
  $ox = [double]$rotation.origin[0]
  $oy = [double]$rotation.origin[1]
  $oz = [double]$rotation.origin[2]
  $axis = [string]$rotation.axis
  $xs = @([double]$from[0], [double]$to[0])
  $ys = @([double]$from[1], [double]$to[1])
  $zs = @([double]$from[2], [double]$to[2])
  $min = Pt 9999 9999 9999
  $max = Pt -9999 -9999 -9999
  foreach ($x in $xs) { foreach ($y in $ys) { foreach ($z in $zs) {
    $p = Rotate-Point $x $y $z $ox $oy $oz $axis $nearest
    if ($p.x -lt $min.x) { $min.x = $p.x }
    if ($p.y -lt $min.y) { $min.y = $p.y }
    if ($p.z -lt $min.z) { $min.z = $p.z }
    if ($p.x -gt $max.x) { $max.x = $p.x }
    if ($p.y -gt $max.y) { $max.y = $p.y }
    if ($p.z -gt $max.z) { $max.z = $p.z }
  } } }
  $normals = @{
    east = @(1.0, 0.0, 0.0); west = @(-1.0, 0.0, 0.0)
    up = @(0.0, 1.0, 0.0); down = @(0.0, -1.0, 0.0)
    south = @(0.0, 0.0, 1.0); north = @(0.0, 0.0, -1.0)
  }
  $moved = @{}
  foreach ($key in @($faces.Keys)) {
    $n = Rotate-Point $normals[$key][0] $normals[$key][1] $normals[$key][2] 0 0 0 $axis $nearest
    $dest = Face-OfNormal $n
    $moved[$dest] = $faces[$key]
  }
  return @{ from = (Pt $min.x $min.y $min.z); to = (Pt $max.x $max.y $max.z); faces = $moved; rotation = $null }
}

function Build-Pal($pal) {
  $model = Get-Content -Raw -Path $pal.model | ConvertFrom-Json
  $texInfo = @{}
  $order = @()
  foreach ($prop in $model.textures.PSObject.Properties) {
    if ($prop.Name -eq "particle") { continue }
    $path = Tex-File ([string]$prop.Value)
    if (-not (Test-Path $path)) { throw "Missing texture $path" }
    $img = [Drawing.Bitmap]::FromFile($path)
    $texInfo[$prop.Name] = @{ path = $path; w = $img.Width; h = $img.Height }
    $img.Dispose()
    $order += $prop.Name
  }
  if (-not $order.Count) { throw "No textures for $($pal.id)" }
  $atlasW = 0
  $atlasH = 0
  foreach ($key in $order) {
    if ($texInfo[$key].w -gt $atlasW) { $atlasW = $texInfo[$key].w }
    $texInfo[$key].y = $atlasH
    $atlasH += $texInfo[$key].h
  }
  $atlas = New-Object Drawing.Bitmap $atlasW, $atlasH, ([Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $gfx = [Drawing.Graphics]::FromImage($atlas)
  $gfx.Clear([Drawing.Color]::FromArgb(0, 0, 0, 0))
  foreach ($key in $order) {
    $img = [Drawing.Bitmap]::FromFile($texInfo[$key].path)
    $gfx.DrawImage($img, 0, $texInfo[$key].y, $img.Width, $img.Height)
    $img.Dispose()
  }
  $gfx.Dispose()
  $texDir = Join-Path $rp "textures\lookout\pal"
  if (-not (Test-Path $texDir)) { New-Item -ItemType Directory -Path $texDir | Out-Null }
  $texPath = Join-Path $texDir "$($pal.id).png"
  $atlas.Save($texPath, [Drawing.Imaging.ImageFormat]::Png)
  $atlas.Dispose()

  $cubes = @()
  $minB = Pt 9999 9999 9999
  $maxB = Pt -9999 -9999 -9999
  $i = 0
  foreach ($el in $model.elements) {
    $faces = @{}
    foreach ($fp in $el.faces.PSObject.Properties) {
      $faces[$fp.Name] = @{
        uv = @([double]$fp.Value.uv[0], [double]$fp.Value.uv[1], [double]$fp.Value.uv[2], [double]$fp.Value.uv[3])
        texture = [string]$fp.Value.texture
      }
    }
    $rot = $null
    if ($el.rotation) {
      $rot = @{
        angle = [double]$el.rotation.angle
        axis = [string]$el.rotation.axis
        origin = @([double]$el.rotation.origin[0], [double]$el.rotation.origin[1], [double]$el.rotation.origin[2])
      }
    }
    $baked = Bake-RightAngles ([double]$el.from[0]) ([double]$el.from[1]) ([double]$el.from[2]) ([double]$el.to[0]) ([double]$el.to[1]) ([double]$el.to[2]) $faces $rot
    $min = Pt 9999 9999 9999
    $max = Pt -9999 -9999 -9999
    foreach ($x in @([double]$baked.from.x, [double]$baked.to.x)) {
      foreach ($y in @([double]$baked.from.y, [double]$baked.to.y)) {
        foreach ($z in @([double]$baked.from.z, [double]$baked.to.z)) {
          $p = Map-Point $x $y $z $pal.front
          if ($p.x -lt $min.x) { $min.x = $p.x }
          if ($p.y -lt $min.y) { $min.y = $p.y }
          if ($p.z -lt $min.z) { $min.z = $p.z }
          if ($p.x -gt $max.x) { $max.x = $p.x }
          if ($p.y -gt $max.y) { $max.y = $p.y }
          if ($p.z -gt $max.z) { $max.z = $p.z }
        }
      }
    }
    $mappedFaces = @{}
    foreach ($key in @($baked.faces.Keys)) {
      $mappedFaces[(Map-FaceName $key $pal.front)] = $baked.faces[$key]
    }
    $boneRot = $null
    $pivot = Pt 0 0 0
    if ($baked.rotation) {
      $pivot = Map-Point $baked.rotation.origin[0] $baked.rotation.origin[1] $baked.rotation.origin[2] $pal.front
      $boneRot = Map-Axis $baked.rotation.axis $baked.rotation.angle $pal.front
      $rox = [double]$baked.rotation.origin[0]
      $roy = [double]$baked.rotation.origin[1]
      $roz = [double]$baked.rotation.origin[2]
      $axis = [string]$baked.rotation.axis
      $angle = [double]$baked.rotation.angle
      foreach ($x in @([double]$baked.from.x, [double]$baked.to.x)) {
        foreach ($y in @([double]$baked.from.y, [double]$baked.to.y)) {
          foreach ($z in @([double]$baked.from.z, [double]$baked.to.z)) {
            $spun = Rotate-Point $x $y $z $rox $roy $roz $axis $angle
            $mp = Map-Point $spun.x $spun.y $spun.z $pal.front
            if ($mp.x -lt $minB.x) { $minB.x = $mp.x }
            if ($mp.y -lt $minB.y) { $minB.y = $mp.y }
            if ($mp.z -lt $minB.z) { $minB.z = $mp.z }
            if ($mp.x -gt $maxB.x) { $maxB.x = $mp.x }
            if ($mp.y -gt $maxB.y) { $maxB.y = $mp.y }
            if ($mp.z -gt $maxB.z) { $maxB.z = $mp.z }
          }
        }
      }
    }
    if ($min.x -lt $minB.x) { $minB.x = $min.x }
    if ($min.y -lt $minB.y) { $minB.y = $min.y }
    if ($min.z -lt $minB.z) { $minB.z = $min.z }
    if ($max.x -gt $maxB.x) { $maxB.x = $max.x }
    if ($max.y -gt $maxB.y) { $maxB.y = $max.y }
    if ($max.z -gt $maxB.z) { $maxB.z = $max.z }
    $cubes += @{ min = $min; max = $max; faces = $mappedFaces; rot = $boneRot; pivot = $pivot; index = $i }
    $i++
  }
  if (-not $cubes.Count) { throw "No cubes for $($pal.id)" }
  $ox = -([double]$minB.x + [double]$maxB.x) / 2.0
  $oy = -[double]$minB.y
  $oz = -([double]$minB.z + [double]$maxB.z) / 2.0

  $body = @()
  $bones = @()
  foreach ($cube in $cubes) {
    $origin = Pt ($cube.min.x + $ox) ($cube.min.y + $oy) ($cube.min.z + $oz)
    $size = Pt ($cube.max.x - $cube.min.x) ($cube.max.y - $cube.min.y) ($cube.max.z - $cube.min.z)
    foreach ($axisName in @("x", "y", "z")) {
      $span = [double]$size.$axisName
      if ([Math]::Abs($span) -lt 0.05) {
        $origin.$axisName = [double]$origin.$axisName - (0.05 - [Math]::Abs($span)) / 2.0
        $size.$axisName = 0.05
      }
    }
    $uvJson = @()
    foreach ($face in @("north", "south", "east", "west", "up", "down")) {
      if (-not $cube.faces.ContainsKey($face)) { continue }
      $info = $cube.faces[$face]
      $texKey = $info.texture.TrimStart("#")
      if (-not $texInfo.ContainsKey($texKey)) { continue }
      $tw = [double]$texInfo[$texKey].w
      $th = [double]$texInfo[$texKey].h
      $ty = [double]$texInfo[$texKey].y
      $u1 = $info.uv[0] * $tw / 16.0
      $v1 = $info.uv[1] * $th / 16.0 + $ty
      $u2 = $info.uv[2] * $tw / 16.0
      $v2 = $info.uv[3] * $th / 16.0 + $ty
      if ([Math]::Abs($u2 - $u1) -lt 0.01 -and [Math]::Abs($v2 - $v1) -lt 0.01) { continue }
      $uvJson += "          `"$face`": { `"uv`": [$(JNum $u1), $(JNum $v1)], `"uv_size`": [$(JNum ($u2 - $u1)), $(JNum ($v2 - $v1))] }"
    }
    if (-not $uvJson.Count) { continue }
    $cubeJson = @"
        {
          "origin": [$(JNum $origin.x), $(JNum $origin.y), $(JNum $origin.z)],
          "size": [$(JNum $size.x), $(JNum $size.y), $(JNum $size.z)],
          "uv": {
$($uvJson -join ",`n")
          }
        }
"@
    if ($cube.rot) {
      $pivot = Pt ($cube.pivot.x + $ox) ($cube.pivot.y + $oy) ($cube.pivot.z + $oz)
      $rotArr = @(0.0, 0.0, 0.0)
      if ($cube.rot.axis -eq "x") { $rotArr[0] = $cube.rot.angle }
      elseif ($cube.rot.axis -eq "y") { $rotArr[1] = $cube.rot.angle }
      else { $rotArr[2] = $cube.rot.angle }
      $bones += @"
      {
        "name": "p$($cube.index)",
        "parent": "root",
        "pivot": [$(JNum $pivot.x), $(JNum $pivot.y), $(JNum $pivot.z)],
        "rotation": [$(JNum $rotArr[0]), $(JNum $rotArr[1]), $(JNum $rotArr[2])],
        "cubes": [
$cubeJson
        ]
      }
"@
    } else {
      $body += $cubeJson
    }
  }
  $boneParts = @()
  $boneParts += @"
      {
        "name": "root",
        "pivot": [0, 0, 0]$(if ($pal.rootYaw) { ",`n        `"rotation`": [0, $(JNum $pal.rootYaw), 0]" } else { "" })
      }
"@
  if ($body.Count) {
    $boneParts += @"
      {
        "name": "body",
        "parent": "root",
        "pivot": [0, 0, 0],
        "cubes": [
$($body -join ",`n")
        ]
      }
"@
  }
  $boneParts += $bones
  $widthBlocks = [Math]::Max(([double]$maxB.x - [double]$minB.x), ([double]$maxB.z - [double]$minB.z)) / 16.0
  $heightBlocks = ([double]$maxB.y - [double]$minB.y) / 16.0
  $boundsW = [Math]::Max(3, [Math]::Ceiling($widthBlocks + 1))
  $boundsH = [Math]::Max(3, [Math]::Ceiling($heightBlocks + 1))
  $geo = @"
{
  "format_version": "1.16.0",
  "minecraft:geometry": [
    {
      "description": {
        "identifier": "geometry.lookout.$($pal.id)",
        "texture_width": $atlasW,
        "texture_height": $atlasH,
        "visible_bounds_width": $boundsW,
        "visible_bounds_height": $boundsH,
        "visible_bounds_offset": [0, $(JNum ($heightBlocks / 2.0)), 0]
      },
      "bones": [
$($boneParts -join ",`n")
      ]
    }
  ]
}
"@
  $geoDir = Join-Path $rp "models\entity"
  [IO.File]::WriteAllText((Join-Path $geoDir "pal_$($pal.id).geo.json"), $geo, $utf8)

  $colW = [Math]::Min(1.4, [Math]::Max(0.4, $widthBlocks))
  $colH = [Math]::Min(2.8, [Math]::Max(0.6, $heightBlocks))
  $scaleLine = ""
  if ([double]$pal.scale -gt 1.01) {
    $scaleLine = "      `"minecraft:scale`": { `"value`": $(JNum $pal.scale) },`n"
  }
  $entity = @"
{
  "format_version": "1.21.0",
  "minecraft:entity": {
    "description": {
      "identifier": "lookout:$($pal.id)",
      "is_spawnable": false,
      "is_summonable": true
    },
    "component_groups": {
      "following": {
        "minecraft:is_tamed": {}
      }
    },
    "components": {
      "minecraft:type_family": { "family": ["lookout_pal", "mob"] },
      "minecraft:health": { "value": 20, "max": 20 },
      "minecraft:collision_box": { "width": $(JNum $colW), "height": $(JNum $colH) },
$scaleLine      "minecraft:movement": { "value": 0.25 },
      "minecraft:movement.basic": {},
      "minecraft:navigation.walk": { "can_path_over_water": true, "can_walk": true, "avoid_water": true },
      "minecraft:jump.static": {},
      "minecraft:physics": { "has_gravity": true, "has_collision": true },
      "minecraft:pushable": { "is_pushable": true, "is_pushable_by_piston": true },
      "minecraft:follow_range": { "value": 32 },
      "minecraft:persistent": {},
      "minecraft:knockback_resistance": { "value": 1 },
      "minecraft:nameable": {},
      "minecraft:tameable": { "probability": 1.0, "tame_items": "minecraft:paper" },
      "minecraft:behavior.float": { "priority": 0 },
      "minecraft:behavior.follow_owner": { "priority": 1, "speed_multiplier": 1.3, "start_distance": 3, "stop_distance": 2 },
      "minecraft:behavior.look_at_player": { "priority": 2, "look_distance": 8 },
      "minecraft:behavior.random_stroll": { "priority": 4, "speed_multiplier": 0.6 },
      "minecraft:damage_sensor": { "triggers": [{ "cause": "all", "deals_damage": false }] }
    },
    "events": {
      "lookout:follow": { "add": { "component_groups": ["following"] } }
    }
  }
}
"@
  [IO.File]::WriteAllText((Join-Path $bp "entities\$($pal.id).json"), $entity, $utf8)
  $client = @"
{
  "format_version": "1.10.0",
  "minecraft:client_entity": {
    "description": {
      "identifier": "lookout:$($pal.id)",
      "materials": { "default": "entity_alphatest" },
      "textures": { "default": "textures/lookout/pal/$($pal.id)" },
      "geometry": { "default": "geometry.lookout.$($pal.id)" },
      "render_controllers": ["controller.render.default"]
    }
  }
}
"@
  [IO.File]::WriteAllText((Join-Path $rp "entity\$($pal.id).json"), $client, $utf8)
  $item = @"
{
  "format_version": "1.21.60",
  "minecraft:item": {
    "description": {
      "identifier": "lookout:call_$($pal.id)",
      "menu_category": { "category": "equipment" }
    },
    "components": {
      "minecraft:icon": "lookout_call_$($pal.id)",
      "minecraft:max_stack_size": 16,
      "minecraft:use_modifiers": { "use_duration": 2, "movement_modifier": 1.0 }
    }
  }
}
"@
  [IO.File]::WriteAllText((Join-Path $bp "items\call_$($pal.id).json"), $item, $utf8)
  $recipe = @"
{
  "format_version": "1.20.10",
  "minecraft:recipe_shapeless": {
    "description": { "identifier": "lookout:call_$($pal.id)" },
    "tags": ["crafting_table"],
    "ingredients": [
      { "item": "$($pal.craft)" },
      { "item": "minecraft:paper" }
    ],
    "result": { "item": "lookout:call_$($pal.id)", "count": 1 }
  }
}
"@
  [IO.File]::WriteAllText((Join-Path $bp "recipes\call_$($pal.id).json"), $recipe, $utf8)
  return $pal
}

$pals = @(
  @{ id = "corn"; name = "Corn"; front = "west"; scale = 1; craft = "minecraft:wheat_seeds"; model = (Join-Path $lookoutModel "mossbit.json") },
  @{ id = "carrot"; name = "My Carrot Guy"; front = "south"; scale = 1; craft = "minecraft:carrot"; model = (Join-Path $lookoutModel "dewling.json") },
  @{ id = "raddish"; name = "Raddish"; front = "west"; scale = 1; craft = "minecraft:beetroot"; model = (Join-Path $lookoutModel "pufflet.json") },
  @{ id = "potato"; name = "Potato"; front = "west"; scale = 1; craft = "minecraft:potato"; model = (Join-Path $lookoutModel "potato.json") },
  @{ id = "pea"; name = "Pea"; front = "north"; scale = 1; craft = "minecraft:melon_seeds"; model = (Join-Path $lookoutModel "pea.json") },
  @{ id = "wheat"; name = "Wheat"; front = "east"; scale = 1; craft = "minecraft:wheat"; model = (Join-Path $lookoutModel "wheat.json") },
  @{ id = "sunflower"; name = "Sunflower"; front = "east"; scale = 1; craft = "minecraft:sunflower"; model = (Join-Path $lookoutModel "sunflower.json") },
  @{ id = "mini_creeper"; name = "Mini Creeper"; front = "west"; scale = 1; craft = "minecraft:gunpowder"; model = (Join-Path $lookoutModel "mini_creeper.json") },
  @{ id = "mushroom"; name = "Mushroom Guy"; front = "east"; scale = 1.75; craft = "minecraft:red_mushroom"; model = (Join-Path $woodModel "walker.json") },
  @{ id = "wood_potato"; name = "Woodlend Potato"; front = "west"; scale = 1.75; craft = "minecraft:baked_potato"; model = (Join-Path $woodModel "potato.json") },
  @{ id = "snowman"; name = "SnowMan"; front = "west"; scale = 1.75; craft = "minecraft:snowball"; model = (Join-Path $woodModel "snowman.json") },
  @{ id = "sister"; name = "Sister Elf"; front = "north"; rootYaw = -90; scale = 1.75; craft = "minecraft:emerald"; model = (Join-Path $woodModel "elf.json") },
  @{ id = "brother"; name = "Brother Elf"; front = "west"; scale = 1.75; craft = "minecraft:amethyst_shard"; model = (Join-Path $woodModel "brother.json") }
)

foreach ($pal in $pals) { Build-Pal $pal | Out-Null }
$built = $pals

$lang = @"
item.lookout:dome_camera.name=Dome Camera
item.lookout:night_camera.name=Night Camera
item.lookout:spy_camera.name=Spy Camera
item.lookout:tablet.name=Lookout Tablet
entity.lookout:dome_rig.name=Dome Camera
entity.lookout:night_rig.name=Night Camera
entity.lookout:spy_rig.name=Spy Camera
"@
$lang = $lang.TrimEnd() + "`n"
$texLines = @(
  '    "lookout_dome_camera": { "textures": "textures/lookout/dome_camera" },',
  '    "lookout_night_camera": { "textures": "textures/lookout/night_camera" },',
  '    "lookout_spy_camera": { "textures": "textures/lookout/spy_camera" },',
  '    "lookout_tablet": { "textures": "textures/lookout/tablet" },'
)
foreach ($pal in $built) {
  $lang += "item.lookout:call_$($pal.id).name=$($pal.name) Caller`n"
  $lang += "entity.lookout:$($pal.id).name=$($pal.name)`n"
  $texLines += "    `"lookout_call_$($pal.id)`": { `"textures`": `"textures/lookout/pal/$($pal.id)`" },"
}
$texLines[-1] = $texLines[-1].TrimEnd(",")
$itemTex = @"
{
  "resource_pack_name": "lookout",
  "texture_name": "atlas.items",
  "texture_data": {
$($texLines -join "`n")
  }
}
"@
[IO.File]::WriteAllText((Join-Path $rp "texts\en_US.lang"), $lang.Trim() + "`n", $utf8)
[IO.File]::WriteAllText((Join-Path $rp "textures\item_texture.json"), $itemTex, $utf8)
Write-Output "lang and icons written"
