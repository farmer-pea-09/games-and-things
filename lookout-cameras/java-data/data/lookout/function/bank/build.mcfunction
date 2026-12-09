fill ~ ~-1 ~ ~8 ~-1 ~6 minecraft:cobblestone replace minecraft:air
fill ~ ~-1 ~ ~8 ~-1 ~6 minecraft:cobblestone replace minecraft:water
fill ~ ~ ~ ~8 ~ ~6 minecraft:stone_bricks
fill ~ ~1 ~ ~8 ~4 ~6 minecraft:air
fill ~ ~1 ~ ~8 ~3 ~ minecraft:stone_bricks
fill ~ ~1 ~6 ~8 ~3 ~6 minecraft:stone_bricks
fill ~ ~1 ~ ~ ~3 ~6 minecraft:stone_bricks
fill ~8 ~1 ~ ~8 ~3 ~6 minecraft:stone_bricks
fill ~1 ~ ~1 ~7 ~ ~5 minecraft:polished_andesite
fill ~2 ~ ~3 ~6 ~ ~5 minecraft:emerald_block
setblock ~3 ~1 ~5 minecraft:emerald_block
setblock ~5 ~1 ~5 minecraft:emerald_block
setblock ~3 ~1 ~4 minecraft:emerald_block
setblock ~5 ~1 ~4 minecraft:emerald_block
setblock ~4 ~1 ~ minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
setblock ~4 ~2 ~ minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
setblock ~2 ~2 ~ minecraft:glass_pane
setblock ~6 ~2 ~ minecraft:glass_pane
fill ~ ~4 ~ ~8 ~4 ~6 minecraft:stone_brick_slab
setblock ~4 ~3 ~2 minecraft:lantern[hanging=true]
setblock ~2 ~2 ~-1 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Bank","color":"gold","bold":true}','{"text":"Emeralds","color":"green"}','{"text":""}','{"text":""}']}}
summon minecraft:marker ~4 ~1 ~1 {Tags:["lookout.bank"]}
summon minecraft:marker ~4 ~1 ~5 {Tags:["lookout.vault"]}
tellraw @a {"text":"A bank full of emeralds is open beside the jail.","color":"green"}
playsound minecraft:block.amethyst_block.chime block @a ~4 ~1 ~ 1 1
