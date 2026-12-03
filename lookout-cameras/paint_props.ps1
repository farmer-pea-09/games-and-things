$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing
$utf8 = New-Object System.Text.UTF8Encoding $false
$root = $PSScriptRoot
$tex = Join-Path $root "java-resource\assets\lookout\textures\item"
$modelDir = Join-Path $root "java-resource\assets\lookout\models\item"
$itemDir = Join-Path $root "java-resource\assets\lookout\items"
$giveDir = Join-Path $root "java-data\data\lookout\function\give"
$recipeDir = Join-Path $root "java-data\data\lookout\recipe"
function Argb([int]$r,[int]$g,[int]$b){ [System.Drawing.Color]::FromArgb(255,$r,$g,$b) }
function Mix($a,$b,[double]$t){ Argb ([int]($a.R+($b.R-$a.R)*$t)) ([int]($a.G+($b.G-$a.G)*$t)) ([int]($a.B+($b.B-$a.B)*$t)) }
function New-Sheet(){ New-Object System.Drawing.Bitmap 64,64 }
function Fill([System.Drawing.Bitmap]$bmp,[int]$x,[int]$y,[int]$w,[int]$h,$c){
  for($yy=$y;$yy -lt ($y+$h);$yy++){ for($xx=$x;$xx -lt ($x+$w);$xx++){ $bmp.SetPixel($xx,$yy,$c) } }
}
function Save-Text([string]$path,[string]$body){ [System.IO.File]::WriteAllText($path, $body.Trim()+"`n", $utf8) }
function Faces([string]$uv){
"        `"north`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"south`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"east`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"west`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"up`": {`"uv`": [$uv], `"texture`": `"#0`"},`r`n        `"down`": {`"uv`": [$uv], `"texture`": `"#0`"}"
}
$H="0, 0, 8, 8"; $S="8, 0, 16, 8"; $G="0, 8, 8, 16"; $M="8, 8, 16, 16"
$display = @'
  "display": {
    "thirdperson_righthand": {"rotation": [70, 35, 0], "translation": [0, 2.5, 0.5], "scale": [0.45, 0.45, 0.45]},
    "thirdperson_lefthand": {"rotation": [70, 35, 0], "translation": [0, 2.5, 0.5], "scale": [0.45, 0.45, 0.45]},
    "firstperson_righthand": {"rotation": [0, 150, 0], "translation": [0, 2, 0], "scale": [0.6, 0.6, 0.6]},
    "firstperson_lefthand": {"rotation": [0, 210, 0], "translation": [0, 2, 0], "scale": [0.6, 0.6, 0.6]},
    "ground": {"translation": [0, 3, 0], "scale": [0.4, 0.4, 0.4]},
    "gui": {"rotation": [28, 220, 0], "translation": [0, -1, 0], "scale": [0.9, 0.9, 0.9]},
    "fixed": {"rotation": [0, 180, 0], "translation": [0, 1, 0], "scale": [0.95, 0.95, 0.95]}
  },
  "gui_light": "front"
'@
function El([string]$from,[string]$to,[string]$uv,[switch]$Glow){
  $shade = ""
  if($Glow){ $shade = '"shade": false, ' }
  $f = Faces $uv
  "    {`"from`": [$from], `"to`": [$to], ${shade}`"faces`": {$f}}"
}
function Save-Model([string]$name,[string[]]$els){
  $body = "{`n  `"credit`": `"Lookout Cameras`",`n  `"textures`": {`"0`": `"lookout:item/$name`", `"particle`": `"lookout:item/$name`"},`n  `"elements`": [`n" + ($els -join ",`n") + "`n  ],`n$display`n}"
  Save-Text (Join-Path $modelDir ($name+".json")) $body
  $item = "{`n  `"model`": { `"type`": `"minecraft:model`", `"model`": `"lookout:item/$name`" }`n}"
  Save-Text (Join-Path $itemDir ($name+".json")) $item
}
function Paint([string]$name,$body,$feature,$shine,$trim){
  $bmp = New-Sheet
  Fill $bmp 0 0 32 32 $body
  Fill $bmp 0 0 32 4 (Mix $body (Argb 255 255 255) 0.28)
  Fill $bmp 0 28 32 4 (Mix $body (Argb 0 0 0) 0.35)
  Fill $bmp 32 0 32 32 $feature
  Fill $bmp 40 8 8 8 (Mix $feature (Argb 255 255 255) 0.45)
  Fill $bmp 0 32 32 32 $shine
  Fill $bmp 32 32 32 32 $trim
  Fill $bmp 32 32 32 3 (Mix $trim (Argb 255 255 255) 0.3)
  $bmp.Save((Join-Path $tex ($name+".png")), [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}
$clay = Argb 176 122 92
$leaf = Argb 72 168 64
$gold = Argb 232 186 64
$glass = Argb 186 230 255
$potion = Argb 210 80 220
$wool = Argb 236 120 168
$paper = Argb 244 228 196
$wood = Argb 120 78 46
$iron = Argb 176 184 196
$wax = Argb 255 214 120
Paint "shelf_pot" $clay $leaf (Argb 120 200 80) $wood
Paint "show_potion" (Argb 210 236 245) $potion (Argb 255 140 230) $glass
Paint "cup_trophy" $gold (Argb 255 220 90) (Argb 255 245 180) $iron
Paint "mini_stand" $iron (Argb 90 200 220) (Argb 230 236 242) (Argb 70 74 84)
Paint "snack_box" (Argb 214 96 64) $paper (Argb 255 186 64) (Argb 120 48 32)
Paint "photo_frame" $wood (Argb 120 190 230) (Argb 255 214 120) $paper
Paint "candle_dish" $wax (Argb 255 120 60) (Argb 255 240 160) $clay
Paint "floor_cushion" $wool (Argb 255 186 214) (Argb 120 210 255) (Argb 150 60 100)

Save-Model "shelf_pot" @(
  (El "5, 0, 5" "11, 4, 11" $H),
  (El "4.4, 3.4, 4.4" "11.6, 5, 11.6" $M),
  (El "6.2, 4.6, 6.2" "9.8, 12, 9.8" $S -Glow),
  (El "4, 7, 6" "12, 9.5, 10" $G -Glow)
)
Save-Model "show_potion" @(
  (El "6, 0, 6" "10, 7, 10" $H),
  (El "6.5, 1, 6.5" "9.5, 5.5, 9.5" $S -Glow),
  (El "7, 7, 7" "9, 9.5, 9" $H),
  (El "7.2, 9.5, 7.2" "8.8, 11, 8.8" $M)
)
Save-Model "cup_trophy" @(
  (El "4, 0, 4" "12, 1.6, 12" $M),
  (El "7, 1.6, 7" "9, 5, 9" $H),
  (El "5, 5, 5" "11, 9, 11" $G -Glow),
  (El "3.2, 6, 6.6" "5, 8, 9.4" $H),
  (El "11, 6, 6.6" "12.8, 8, 9.4" $H)
)
Save-Model "mini_stand" @(
  (El "4, 0, 4" "12, 1.2, 12" $M),
  (El "7.3, 1.2, 7.3" "8.7, 8, 8.7" $H),
  (El "4, 6.4, 7.2" "12, 7.4, 8.8" $H),
  (El "6.2, 8, 6.2" "9.8, 11.6, 9.8" $S -Glow)
)
Save-Model "snack_box" @(
  (El "3, 0, 4" "13, 5, 12" $H),
  (El "3.4, 4.6, 4.4" "12.6, 6.2, 11.6" $S -Glow),
  (El "6, 6.2, 7" "10, 7.4, 9" $G)
)
Save-Model "photo_frame" @(
  (El "2, 1, 7" "14, 13, 8.4" $H),
  (El "3.2, 2.4, 6.4" "12.8, 11.6, 7.1" $S -Glow),
  (El "6, 0, 7.6" "10, 2, 10.4" $M)
)
Save-Model "candle_dish" @(
  (El "4, 0, 4" "12, 1.4, 12" $M),
  (El "7, 1.4, 7" "9, 7, 9" $H),
  (El "7.2, 7, 7.2" "8.8, 9.2, 8.8" $G -Glow)
)
Save-Model "floor_cushion" @(
  (El "2, 0, 3" "14, 2.6, 13" $H),
  (El "3, 2.2, 4" "13, 3.4, 12" $S -Glow)
)

$gives = @{
  pot = @("shelf_pot","Shelf Pot","green","pot")
  potion = @("show_potion","Show Potion","light_purple","potion")
  trophy = @("cup_trophy","Cup Trophy","gold","trophy")
  stand = @("mini_stand","Mini Stand","white","stand")
  snack = @("snack_box","Snack Box","gold","snack")
  frame = @("photo_frame","Photo Frame","aqua","frame")
  candle = @("candle_dish","Candle Dish","yellow","candle")
  cushion = @("floor_cushion","Floor Cushion","light_purple","cushion")
}
foreach($k in $gives.Keys){
  $m = $gives[$k][0]; $n = $gives[$k][1]; $c = $gives[$k][2]; $id = $gives[$k][3]
  Save-Text (Join-Path $giveDir ($id+".mcfunction")) "give @s minecraft:carrot_on_a_stick[minecraft:item_model=`"lookout:$m`",minecraft:item_name={text:`"$n`",italic:false,color:`"$c`"},minecraft:custom_data={lookout:{id:`"$id`"}}]"
}
function Recipe([string]$file,[string]$pat,[string]$keys,[string]$model,[string]$name,[string]$color,[string]$id){
  $body = @"
{
  "type": "minecraft:crafting_shaped",
  "category": "equipment",
  "group": "lookout",
  "pattern": [$pat],
  "key": {$keys},
  "result": {
    "id": "minecraft:carrot_on_a_stick",
    "count": 1,
    "components": {
      "minecraft:item_model": "lookout:$model",
      "minecraft:item_name": {"text": "$name", "color": "$color", "italic": false},
      "minecraft:custom_data": {"lookout": {"id": "$id"}}
    }
  }
}
"@
  Save-Text (Join-Path $recipeDir ($file+".json")) $body
}
Recipe "shelf_pot" '" M ", "MPM", " M "' '"M": "minecraft:moss_block", "P": "minecraft:flower_pot"' "shelf_pot" "Shelf Pot" "green" "pot"
Recipe "show_potion" '" G ", " B ", " G "' '"G": "minecraft:glow_berries", "B": "minecraft:glass_bottle"' "show_potion" "Show Potion" "light_purple" "potion"
Recipe "cup_trophy" '"G G", " I ", "III"' '"G": "minecraft:gold_ingot", "I": "minecraft:iron_ingot"' "cup_trophy" "Cup Trophy" "gold" "trophy"
Recipe "mini_stand" '" N ", " A ", " N "' '"N": "minecraft:iron_nugget", "A": "minecraft:armor_stand"' "mini_stand" "Mini Stand" "white" "stand"
Recipe "snack_box" '"PPP", "PBP", "PPP"' '"P": "minecraft:paper", "B": "minecraft:bread"' "snack_box" "Snack Box" "gold" "snack"
Recipe "photo_frame" '"SGS", "L L", "SSS"' '"S": "minecraft:stick", "G": "minecraft:glass_pane", "L": "minecraft:leather"' "photo_frame" "Photo Frame" "aqua" "frame"
Recipe "candle_dish" '" C ", "BBB", "   "' '"C": "minecraft:candle", "B": "minecraft:brick"' "candle_dish" "Candle Dish" "yellow" "candle"
Recipe "floor_cushion" '"WWW", "WSW", "WWW"' '"W": "minecraft:white_wool", "S": "minecraft:string"' "floor_cushion" "Floor Cushion" "light_purple" "cushion"
Write-Output "props"
