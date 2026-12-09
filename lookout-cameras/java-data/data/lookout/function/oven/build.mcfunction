fill ~ ~-1 ~ ~11 ~-1 ~9 minecraft:cobblestone replace minecraft:air
fill ~ ~-1 ~ ~11 ~-1 ~9 minecraft:cobblestone replace minecraft:water
fill ~ ~ ~ ~11 ~ ~9 minecraft:smooth_sandstone
fill ~ ~1 ~ ~11 ~5 ~9 minecraft:air
fill ~ ~1 ~ ~11 ~4 ~ minecraft:white_terracotta
fill ~ ~1 ~9 ~11 ~4 ~9 minecraft:white_terracotta
fill ~ ~1 ~ ~ ~4 ~9 minecraft:white_terracotta
fill ~11 ~1 ~ ~11 ~4 ~9 minecraft:white_terracotta
fill ~ ~4 ~ ~11 ~4 ~9 minecraft:bricks
fill ~1 ~1 ~1 ~10 ~4 ~8 minecraft:air
fill ~1 ~ ~1 ~10 ~ ~8 minecraft:calcite
fill ~2 ~ ~1 ~2 ~ ~8 minecraft:red_terracotta
fill ~4 ~ ~1 ~4 ~ ~8 minecraft:red_terracotta
fill ~6 ~ ~1 ~6 ~ ~8 minecraft:red_terracotta
fill ~8 ~ ~1 ~8 ~ ~8 minecraft:red_terracotta
fill ~10 ~ ~1 ~10 ~ ~8 minecraft:red_terracotta
fill ~ ~5 ~ ~11 ~5 ~9 minecraft:brick_slab
fill ~3 ~4 ~-1 ~7 ~4 ~-1 minecraft:red_terracotta
setblock ~3 ~3 ~-1 minecraft:red_wall_banner[facing=north]
setblock ~7 ~3 ~-1 minecraft:red_wall_banner[facing=north]
setblock ~3 ~2 ~ minecraft:glass_pane
setblock ~8 ~2 ~ minecraft:glass_pane
setblock ~5 ~2 ~8 minecraft:glass_pane
setblock ~5 ~1 ~ minecraft:oak_door[facing=north,half=lower,hinge=left,open=false]
setblock ~5 ~2 ~ minecraft:oak_door[facing=north,half=upper,hinge=left,open=false]
setblock ~3 ~2 ~-1 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"The Red Oven","color":"red","bold":true}','{"text":"Hot slices","color":"gold"}','{"text":""}','{"text":""}']}}
fill ~1 ~1 ~5 ~3 ~3 ~8 minecraft:bricks
fill ~2 ~1 ~6 ~2 ~2 ~7 minecraft:air
setblock ~2 ~1 ~6 minecraft:smoker[facing=south,lit=true]
setblock ~2 ~1 ~7 minecraft:campfire[lit=true]
fill ~2 ~6 ~7 ~2 ~8 ~7 minecraft:bricks
setblock ~2 ~9 ~7 minecraft:campfire[lit=true]
setblock ~2 ~1 ~3 minecraft:barrel[facing=east]{Items:[{Slot:0b,id:"minecraft:wheat",count:32},{Slot:1b,id:"minecraft:beetroot",count:16},{Slot:2b,id:"minecraft:sweet_berries",count:16},{Slot:3b,id:"minecraft:brown_mushroom",count:16},{Slot:4b,id:"minecraft:milk_bucket",count:1},{Slot:5b,id:"minecraft:milk_bucket",count:1},{Slot:6b,id:"minecraft:milk_bucket",count:1},{Slot:7b,id:"minecraft:milk_bucket",count:1}]}
setblock ~2 ~1 ~4 minecraft:barrel[facing=east]
setblock ~3 ~1 ~3 minecraft:oak_slab[type=top]
setblock ~3 ~1 ~4 minecraft:oak_slab[type=top]
setblock ~4 ~2 ~1 minecraft:stone_button[facing=south,face=wall]
setblock ~2 ~2 ~4 minecraft:stone_button[facing=north,face=wall]
setblock ~1 ~2 ~4 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Cook","color":"red","bold":true}','{"text":"Use the oven","color":"gold"}','{"text":""}','{"text":""}']}}
summon minecraft:interaction ~2 ~1 ~6 {Tags:["lookout.cookhit"],width:1.5f,height:1.5f,response:1b}
setblock ~7 ~1 ~3 minecraft:oak_fence
setblock ~7 ~2 ~3 minecraft:red_carpet
setblock ~6 ~1 ~3 minecraft:oak_stairs[facing=east]
setblock ~8 ~1 ~3 minecraft:oak_stairs[facing=west]
setblock ~7 ~1 ~6 minecraft:oak_fence
setblock ~7 ~2 ~6 minecraft:red_carpet
setblock ~6 ~1 ~6 minecraft:oak_stairs[facing=east]
setblock ~8 ~1 ~6 minecraft:oak_stairs[facing=west]
setblock ~1 ~1 ~1 minecraft:potted_poppy
setblock ~10 ~1 ~1 minecraft:potted_dandelion
setblock ~5 ~4 ~4 minecraft:lantern[hanging=true]
setblock ~8 ~4 ~6 minecraft:lantern[hanging=true]
setblock ~8 ~ ~-2 minecraft:smooth_sandstone
setblock ~9 ~ ~-2 minecraft:smooth_sandstone
setblock ~8 ~1 ~-2 minecraft:oak_fence
summon minecraft:minecart ~9 ~1 ~-2 {Tags:["lookout.cart"]}
setblock ~9 ~1 ~-1 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Deliveries","color":"gold"}','{"text":"Run it hot","color":"red"}','{"text":""}','{"text":""}']}}
fill ~13 ~ ~2 ~16 ~ ~8 minecraft:cobblestone
fill ~14 ~ ~3 ~15 ~ ~7 minecraft:grass_block
setblock ~15 ~ ~3 minecraft:farmland
setblock ~14 ~ ~4 minecraft:farmland
setblock ~14 ~1 ~3 minecraft:sweet_berry_bush[age=3]
setblock ~15 ~1 ~3 minecraft:wheat[age=7]
setblock ~14 ~1 ~4 minecraft:beetroots[age=3]
setblock ~15 ~1 ~4 minecraft:sweet_berry_bush[age=3]
fill ~13 ~1 ~2 ~16 ~1 ~2 minecraft:oak_fence
fill ~13 ~1 ~8 ~16 ~1 ~8 minecraft:oak_fence
fill ~13 ~1 ~3 ~13 ~1 ~7 minecraft:oak_fence
fill ~16 ~1 ~3 ~16 ~1 ~7 minecraft:oak_fence
summon minecraft:cow ~14 ~1 ~6 {Tags:["lookout.dairy"],PersistenceRequired:1b,Invulnerable:1b}
summon minecraft:villager ~5 ~1 ~3 {Tags:["lookout.chef"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,CustomNameVisible:1b,Rotation:[90.0f,0.0f],CustomName:{text:"Chef",color:"gold"},VillagerData:{type:"minecraft:plains",profession:"minecraft:butcher",level:3}}
summon minecraft:marker ~5 ~1 ~4 {Tags:["lookout.oven","lookout.cookspot"]}
summon minecraft:marker ~4 ~2 ~1 {Tags:["lookout.ovenorder"]}
summon minecraft:marker ~2 ~2 ~4 {Tags:["lookout.ovenbake"]}
tellraw @a {"text":"The Red Oven is open. Take an order, cook the pizza in the oven, and run it to the neighbor.","color":"gold"}
playsound minecraft:block.bell.use block @a ~5 ~2 ~1 1 1
