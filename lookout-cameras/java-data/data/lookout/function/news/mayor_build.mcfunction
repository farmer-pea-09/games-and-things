fill ~ ~-1 ~ ~10 ~-1 ~8 minecraft:cobblestone replace minecraft:air
fill ~ ~-1 ~ ~10 ~-1 ~8 minecraft:cobblestone replace minecraft:water
fill ~ ~-1 ~ ~10 ~-1 ~8 minecraft:cobblestone replace minecraft:cave_air
fill ~ ~ ~ ~10 ~ ~8 minecraft:stone_bricks
fill ~ ~1 ~ ~10 ~8 ~8 minecraft:air
fill ~ ~1 ~ ~10 ~4 ~ minecraft:stone_bricks
fill ~ ~1 ~8 ~10 ~4 ~8 minecraft:stone_bricks
fill ~ ~1 ~ ~ ~4 ~8 minecraft:stone_bricks
fill ~10 ~1 ~ ~10 ~4 ~8 minecraft:stone_bricks
fill ~ ~1 ~ ~ ~5 ~ minecraft:dark_oak_log
fill ~10 ~1 ~ ~10 ~5 ~ minecraft:dark_oak_log
fill ~ ~1 ~8 ~ ~5 ~8 minecraft:dark_oak_log
fill ~10 ~1 ~8 ~10 ~5 ~8 minecraft:dark_oak_log
fill ~1 ~ ~1 ~9 ~ ~7 minecraft:polished_andesite
setblock ~2 ~2 ~ minecraft:glass_pane
setblock ~3 ~2 ~ minecraft:glass_pane
setblock ~7 ~2 ~ minecraft:glass_pane
setblock ~8 ~2 ~ minecraft:glass_pane
setblock ~2 ~2 ~8 minecraft:glass_pane
setblock ~3 ~2 ~8 minecraft:glass_pane
setblock ~7 ~2 ~8 minecraft:glass_pane
setblock ~8 ~2 ~8 minecraft:glass_pane
setblock ~ ~2 ~2 minecraft:glass_pane
setblock ~ ~2 ~3 minecraft:glass_pane
setblock ~ ~2 ~5 minecraft:glass_pane
setblock ~ ~2 ~6 minecraft:glass_pane
setblock ~10 ~2 ~2 minecraft:glass_pane
setblock ~10 ~2 ~3 minecraft:glass_pane
setblock ~10 ~2 ~5 minecraft:glass_pane
setblock ~10 ~2 ~6 minecraft:glass_pane
setblock ~5 ~1 ~ minecraft:dark_oak_door[facing=north,half=lower,hinge=left,open=false]
setblock ~5 ~2 ~ minecraft:dark_oak_door[facing=north,half=upper,hinge=left,open=false]
fill ~ ~5 ~ ~10 ~5 ~8 minecraft:dark_oak_planks
fill ~1 ~6 ~1 ~9 ~6 ~7 minecraft:dark_oak_slab
setblock ~8 ~6 ~6 minecraft:bricks
setblock ~8 ~7 ~6 minecraft:bricks
setblock ~8 ~8 ~6 minecraft:campfire[lit=true]
setblock ~3 ~4 ~3 minecraft:lantern[hanging=true]
setblock ~7 ~4 ~3 minecraft:lantern[hanging=true]
setblock ~5 ~4 ~6 minecraft:lantern[hanging=true]
fill ~5 ~1 ~2 ~5 ~1 ~6 minecraft:red_carpet
setblock ~1 ~1 ~6 minecraft:bookshelf
setblock ~1 ~2 ~6 minecraft:bookshelf
setblock ~2 ~1 ~6 minecraft:lectern[facing=east]
setblock ~3 ~1 ~6 minecraft:potted_oxeye_daisy
setblock ~8 ~1 ~5 minecraft:white_bed[facing=west,part=foot]
setblock ~7 ~1 ~5 minecraft:white_bed[facing=west,part=head]
setblock ~3 ~ ~-1 minecraft:stone_bricks
setblock ~3 ~1 ~-1 minecraft:lantern
setblock ~5 ~ ~-1 minecraft:polished_blackstone
setblock ~7 ~ ~-1 minecraft:stone_bricks
setblock ~7 ~1 ~-1 minecraft:bell[attachment=floor,facing=south]
setblock ~4 ~2 ~-1 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Grand House","color":"gold","bold":true}','{"text":"Mayor","color":"dark_green"}','{"text":""}','{"text":""}']}}
summon minecraft:marker ~8 ~1 ~5 {Tags:["lookout.seenbed"]}
summon minecraft:marker ~5 ~1 ~4 {Tags:["lookout.mayor"]}
summon minecraft:villager ~4 ~1 ~3 {Tags:["lookout.mayor"],PersistenceRequired:1b,NoAI:1b,Invulnerable:1b,CustomNameVisible:1b,Silent:0b,CanPickUpLoot:0b,Rotation:[180.0f,0.0f],CustomName:{text:"Mayor",color:"gold"},VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:5}}
execute if biome ~4 ~1 ~3 #minecraft:is_savanna run data modify entity @n[type=minecraft:villager,tag=lookout.mayor] VillagerData.type set value "minecraft:savanna"
execute if biome ~4 ~1 ~3 #minecraft:is_jungle run data modify entity @n[type=minecraft:villager,tag=lookout.mayor] VillagerData.type set value "minecraft:jungle"
execute if biome ~4 ~1 ~3 #minecraft:is_taiga run data modify entity @n[type=minecraft:villager,tag=lookout.mayor] VillagerData.type set value "minecraft:taiga"
execute if biome ~4 ~1 ~3 minecraft:desert run data modify entity @n[type=minecraft:villager,tag=lookout.mayor] VillagerData.type set value "minecraft:desert"
execute if biome ~4 ~1 ~3 minecraft:swamp run data modify entity @n[type=minecraft:villager,tag=lookout.mayor] VillagerData.type set value "minecraft:swamp"
execute if biome ~4 ~1 ~3 minecraft:snowy_plains run data modify entity @n[type=minecraft:villager,tag=lookout.mayor] VillagerData.type set value "minecraft:snow"
effect give @n[type=minecraft:villager,tag=lookout.mayor] minecraft:glowing 20 0 true
playsound minecraft:block.bell.use block @a ~5 ~2 ~ 1 1
particle minecraft:happy_villager ~5 ~2 ~4 1 1 1 0 20
tellraw @a[tag=lookout.mayorwait] {"text":"A mayor has settled in a grand house.","color":"gold"}
function lookout:news/orphan_beside
function lookout:jail/beside
