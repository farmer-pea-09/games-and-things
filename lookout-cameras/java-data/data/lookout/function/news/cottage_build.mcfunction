fill ~ ~-1 ~ ~5 ~-1 ~4 minecraft:cobblestone replace minecraft:air
fill ~ ~ ~ ~5 ~ ~4 minecraft:oak_planks
fill ~ ~1 ~ ~5 ~4 ~4 minecraft:air
fill ~ ~1 ~ ~5 ~3 ~ minecraft:oak_planks
fill ~ ~1 ~4 ~5 ~3 ~4 minecraft:oak_planks
fill ~ ~1 ~ ~ ~3 ~4 minecraft:oak_planks
fill ~5 ~1 ~ ~5 ~3 ~4 minecraft:oak_planks
fill ~1 ~ ~1 ~4 ~ ~3 minecraft:oak_planks
setblock ~2 ~1 ~ minecraft:oak_door[facing=north,half=lower,hinge=left,open=false]
setblock ~2 ~2 ~ minecraft:oak_door[facing=north,half=upper,hinge=left,open=false]
setblock ~4 ~2 ~ minecraft:glass_pane
setblock ~ ~2 ~2 minecraft:glass_pane
fill ~ ~4 ~ ~5 ~4 ~4 minecraft:oak_slab
setblock ~3 ~1 ~2 minecraft:white_bed[facing=east,part=foot]
setblock ~4 ~1 ~2 minecraft:white_bed[facing=east,part=head]
setblock ~1 ~3 ~1 minecraft:lantern[hanging=true]
setblock ~1 ~2 ~-1 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Home","color":"gold","bold":true}','{"text":""}','{"text":""}','{"text":""}']}}
summon minecraft:marker ~3 ~1 ~2 {Tags:["lookout.seenbed"]}
data merge entity @s {Age:1,IsBaby:0b,NoAI:0b,Invulnerable:0b,PersistenceRequired:1b,CustomNameVisible:1b}
tp @s ~2 ~1 ~2
tag @s remove lookout.child
tag @s remove lookout.waitspot
tag @s remove lookout.sit
tag @s remove lookout.orphanage
tag @s add lookout.grown
scoreboard players set @s lookout.grow -1
scoreboard players set @a[tag=lookout.papa] lookout.kid 0
tellraw @a[tag=lookout.papa] [{"selector":"@s","color":"aqua"},{"text":" grew up and built a house beside yours.","color":"gold"}]
playsound minecraft:block.wooden_door.open block @a ~2 ~1 ~ 0.7 1
