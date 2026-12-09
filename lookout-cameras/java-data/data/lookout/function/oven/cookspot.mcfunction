execute if block ~-1 ~1 ~2 minecraft:stone_button run setblock ~-1 ~1 ~2 minecraft:air
setblock ~-3 ~1 ~ minecraft:stone_button[facing=north,face=wall]
setblock ~-4 ~1 ~ minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Cook","color":"red","bold":true}','{"text":"Use the oven","color":"gold"}','{"text":""}','{"text":""}']}}
kill @e[type=minecraft:marker,tag=lookout.ovenbake,distance=..20]
summon minecraft:marker ~-3 ~1 ~ {Tags:["lookout.ovenbake"]}
execute unless entity @e[type=minecraft:interaction,tag=lookout.cookhit,distance=..8] run summon minecraft:interaction ~-3 ~ ~2 {Tags:["lookout.cookhit"],width:1.5f,height:1.5f,response:1b}
tp @n[type=minecraft:villager,tag=lookout.chef,distance=..16] ~ ~ ~-1 90 0
tag @s add lookout.cookspot
tellraw @a[distance=..24] {"text":"The oven is clear. You can cook the pizza there.","color":"gold"}
