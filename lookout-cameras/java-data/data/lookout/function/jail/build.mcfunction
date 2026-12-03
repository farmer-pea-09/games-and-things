fill ~ ~-1 ~ ~6 ~-1 ~7 minecraft:cobblestone replace minecraft:air
fill ~ ~-1 ~ ~6 ~-1 ~7 minecraft:cobblestone replace minecraft:water
fill ~ ~ ~ ~6 ~ ~7 minecraft:stone_bricks
fill ~ ~1 ~ ~6 ~4 ~7 minecraft:air
fill ~ ~1 ~ ~6 ~3 ~ minecraft:stone_bricks
fill ~ ~1 ~7 ~6 ~3 ~7 minecraft:stone_bricks
fill ~ ~1 ~ ~ ~3 ~7 minecraft:stone_bricks
fill ~6 ~1 ~ ~6 ~3 ~7 minecraft:stone_bricks
fill ~1 ~ ~1 ~5 ~ ~3 minecraft:smooth_stone
fill ~1 ~ ~5 ~5 ~ ~6 minecraft:stone
fill ~1 ~1 ~4 ~5 ~3 ~4 minecraft:iron_bars
fill ~1 ~1 ~5 ~1 ~3 ~6 minecraft:iron_bars
fill ~2 ~3 ~7 ~4 ~3 ~7 minecraft:iron_bars
setblock ~3 ~1 ~ minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock ~3 ~2 ~ minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
setblock ~3 ~1 ~4 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock ~3 ~2 ~4 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
setblock ~1 ~2 ~ minecraft:glass_pane
setblock ~5 ~2 ~ minecraft:glass_pane
fill ~ ~4 ~ ~6 ~4 ~7 minecraft:stone_brick_slab
setblock ~2 ~1 ~2 minecraft:lectern[facing=east,has_book=false]
setblock ~4 ~3 ~2 minecraft:lantern[hanging=true]
setblock ~2 ~2 ~-1 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Jail","color":"gold","bold":true}','{"text":"Officer","color":"dark_gray"}','{"text":""}','{"text":""}']}}
setblock ~7 ~2 ~5 minecraft:stone_button[face=wall,facing=east]
setblock ~7 ~2 ~6 minecraft:oak_wall_sign[facing=east]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Release","color":"gold","bold":true}','{"text":""}','{"text":""}','{"text":""}']}}
summon minecraft:marker ~3 ~1 ~5 {Tags:["lookout.cell","lookout.jail"]}
summon minecraft:marker ~7 ~2 ~5 {Tags:["lookout.release","lookout.jail"]}
execute as @a[tag=lookout.mayorwait] run function lookout:jail/give_cuffs
tellraw @a[tag=lookout.mayorwait] {"text":"A jail is open. Sneak and use the handcuffs on a villager, then walk them to the cell.","color":"gold"}
playsound minecraft:block.iron_door.close block @a ~3 ~1 ~ 0.7 0.8
