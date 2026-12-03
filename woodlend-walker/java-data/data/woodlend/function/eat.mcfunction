setblock ~ ~ ~ minecraft:air
execute if entity @s[tag=!woodlend.potato,tag=!woodlend.snow,tag=!woodlend.elf] run particle minecraft:item{item:{id:"minecraft:red_mushroom"}} ~ ~0.3 ~ 0.15 0.15 0.15 0.02 10
execute if entity @s[tag=woodlend.potato] run particle minecraft:item{item:{id:"minecraft:potato"}} ~ ~0.3 ~ 0.15 0.15 0.15 0.02 10
execute if entity @s[tag=woodlend.snow] run particle minecraft:item{item:{id:"minecraft:snowball"}} ~ ~0.3 ~ 0.15 0.15 0.15 0.02 10
execute if entity @s[tag=woodlend.elf] run particle minecraft:item{item:{id:"minecraft:cake"}} ~ ~0.3 ~ 0.15 0.15 0.15 0.02 10
playsound minecraft:entity.generic.eat neutral @a ~ ~ ~ 1 1
execute if entity @s[tag=!woodlend.potato,tag=!woodlend.snow,tag=!woodlend.elf] run title @a[distance=..24] actionbar {"text":"The mushroom guy eats it and forgets you.","color":"gold"}
execute if entity @s[tag=woodlend.potato] run title @a[distance=..24] actionbar {"text":"The potato eats it and forgets you.","color":"gold"}
execute if entity @s[tag=woodlend.snow] run title @a[distance=..24] actionbar {"text":"The snowman eats it and forgets you.","color":"gold"}
execute if entity @s[tag=woodlend.brother] run title @a[distance=..24] actionbar {"text":"The brother elf eats it and forgets you.","color":"gold"}
execute if entity @s[tag=woodlend.elf,tag=!woodlend.brother] run title @a[distance=..24] actionbar {"text":"The sister elf eats it and forgets you.","color":"gold"}
tag @s add woodlend.calm
tag @s remove woodlend.eating
data modify entity @s AngerTime set value 0
data remove entity @s AngryAt
kill @e[type=minecraft:pig,tag=woodlend.thispig]
kill @e[type=minecraft:marker,tag=woodlend.this]
