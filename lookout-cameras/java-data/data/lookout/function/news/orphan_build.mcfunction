fill ~ ~-1 ~ ~12 ~-1 ~9 minecraft:cobblestone replace minecraft:air
fill ~ ~-1 ~ ~12 ~-1 ~9 minecraft:cobblestone replace minecraft:water
fill ~ ~ ~ ~12 ~ ~9 minecraft:white_terracotta
fill ~ ~1 ~ ~12 ~5 ~9 minecraft:air
fill ~ ~1 ~3 ~12 ~3 ~3 minecraft:white_terracotta
fill ~ ~1 ~9 ~12 ~3 ~9 minecraft:white_terracotta
fill ~ ~1 ~3 ~ ~3 ~9 minecraft:white_terracotta
fill ~12 ~1 ~3 ~12 ~3 ~9 minecraft:white_terracotta
fill ~ ~1 ~3 ~ ~4 ~3 minecraft:stripped_birch_log
fill ~12 ~1 ~3 ~12 ~4 ~3 minecraft:stripped_birch_log
fill ~ ~1 ~9 ~ ~4 ~9 minecraft:stripped_birch_log
fill ~12 ~1 ~9 ~12 ~4 ~9 minecraft:stripped_birch_log
fill ~1 ~ ~4 ~11 ~ ~8 minecraft:calcite
fill ~1 ~ ~ ~11 ~ ~2 minecraft:moss_block
fill ~1 ~1 ~ ~11 ~1 ~ minecraft:oak_fence
fill ~1 ~1 ~1 ~1 ~1 ~2 minecraft:oak_fence
fill ~11 ~1 ~1 ~11 ~1 ~2 minecraft:oak_fence
setblock ~6 ~1 ~ minecraft:air
setblock ~2 ~1 ~1 minecraft:potted_dandelion
setblock ~3 ~1 ~1 minecraft:hay_block
setblock ~4 ~1 ~1 minecraft:potted_cornflower
setblock ~8 ~1 ~1 minecraft:potted_poppy
setblock ~9 ~1 ~1 minecraft:oak_fence
setblock ~9 ~2 ~1 minecraft:oak_fence
setblock ~10 ~2 ~1 minecraft:oak_fence
setblock ~10 ~1 ~1 minecraft:potted_oxeye_daisy
setblock ~4 ~1 ~3 minecraft:pink_terracotta
setblock ~4 ~2 ~3 minecraft:pink_terracotta
setblock ~5 ~1 ~3 minecraft:yellow_terracotta
setblock ~5 ~2 ~3 minecraft:yellow_terracotta
setblock ~7 ~1 ~3 minecraft:yellow_terracotta
setblock ~7 ~2 ~3 minecraft:yellow_terracotta
setblock ~8 ~1 ~3 minecraft:light_blue_terracotta
setblock ~8 ~2 ~3 minecraft:light_blue_terracotta
setblock ~3 ~2 ~3 minecraft:glass_pane
setblock ~9 ~2 ~3 minecraft:glass_pane
setblock ~6 ~1 ~3 minecraft:birch_door[facing=north,half=lower,hinge=left,open=false]
setblock ~6 ~2 ~3 minecraft:birch_door[facing=north,half=upper,hinge=left,open=false]
fill ~ ~4 ~3 ~12 ~4 ~9 minecraft:birch_planks
fill ~1 ~5 ~4 ~11 ~5 ~8 minecraft:birch_slab
setblock ~3 ~3 ~5 minecraft:lantern[hanging=true]
setblock ~9 ~3 ~5 minecraft:lantern[hanging=true]
setblock ~2 ~1 ~5 minecraft:cake
fill ~3 ~1 ~4 ~9 ~1 ~4 minecraft:light_blue_carpet
setblock ~2 ~1 ~6 minecraft:bookshelf
setblock ~10 ~1 ~6 minecraft:bookshelf
setblock ~3 ~1 ~7 minecraft:white_bed[facing=south,part=foot]
setblock ~3 ~1 ~8 minecraft:white_bed[facing=south,part=head]
setblock ~6 ~1 ~7 minecraft:pink_bed[facing=south,part=foot]
setblock ~6 ~1 ~8 minecraft:pink_bed[facing=south,part=head]
setblock ~9 ~1 ~7 minecraft:light_blue_bed[facing=south,part=foot]
setblock ~9 ~1 ~8 minecraft:light_blue_bed[facing=south,part=head]
setblock ~5 ~2 ~2 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Orphanage","color":"gold","bold":true}','{"text":"Caretaker","color":"dark_green"}','{"text":""}','{"text":""}']}}
summon minecraft:marker ~3 ~1 ~7 {Tags:["lookout.seenbed"]}
summon minecraft:marker ~6 ~1 ~5 {Tags:["lookout.orphanage","lookout.yard"]}
summon minecraft:villager ~5 ~1 ~5 {Tags:["lookout.keeper","lookout.orphanage"],PersistenceRequired:1b,NoAI:1b,Invulnerable:1b,CustomNameVisible:1b,CanPickUpLoot:0b,Rotation:[180.0f,0.0f],CustomName:{text:"Caretaker",color:"gold"},VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:2}}
summon minecraft:villager ~3 ~1 ~6 {Tags:["lookout.ward","lookout.orphanage"],PersistenceRequired:1b,NoAI:1b,Invulnerable:1b,CanPickUpLoot:0b,IsBaby:1b,Age:-999999,VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:1}}
summon minecraft:villager ~6 ~1 ~6 {Tags:["lookout.ward","lookout.orphanage"],PersistenceRequired:1b,NoAI:1b,Invulnerable:1b,CanPickUpLoot:0b,IsBaby:1b,Age:-999999,VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:1}}
summon minecraft:villager ~9 ~1 ~6 {Tags:["lookout.ward","lookout.orphanage"],PersistenceRequired:1b,NoAI:1b,Invulnerable:1b,CanPickUpLoot:0b,IsBaby:1b,Age:-999999,VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:1}}
playsound minecraft:block.wooden_door.open block @a ~6 ~1 ~3 0.6 1.2
tellraw @a[tag=lookout.mayorwait] {"text":"An orphanage has opened. The caretaker can help you adopt a child.","color":"gold"}
