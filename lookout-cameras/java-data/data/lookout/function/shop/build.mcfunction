fill ~ ~-1 ~ ~26 ~-1 ~11 minecraft:cobblestone replace minecraft:air
fill ~ ~-1 ~ ~26 ~-1 ~11 minecraft:cobblestone replace minecraft:water
fill ~ ~ ~ ~26 ~ ~11 minecraft:grass_block
fill ~ ~1 ~ ~26 ~8 ~11 minecraft:air
fill ~ ~ ~1 ~26 ~ ~3 minecraft:dirt_path
setblock ~0 ~1 ~1 minecraft:oak_fence
setblock ~0 ~2 ~1 minecraft:oak_fence
setblock ~0 ~1 ~3 minecraft:oak_fence
setblock ~0 ~2 ~3 minecraft:oak_fence
setblock ~0 ~3 ~1 minecraft:red_wool
setblock ~0 ~3 ~2 minecraft:orange_wool
setblock ~0 ~3 ~3 minecraft:yellow_wool
setblock ~26 ~1 ~1 minecraft:oak_fence
setblock ~26 ~2 ~1 minecraft:oak_fence
setblock ~26 ~1 ~3 minecraft:oak_fence
setblock ~26 ~2 ~3 minecraft:oak_fence
setblock ~26 ~3 ~1 minecraft:lime_wool
setblock ~26 ~3 ~2 minecraft:light_blue_wool
setblock ~26 ~3 ~3 minecraft:purple_wool
setblock ~13 ~1 ~0 minecraft:oak_sign[rotation=0,waxed=true]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Shop Lane","color":"gold","bold":true}','{"text":"Sunrise to sunset","color":"black"}','{"text":"Break at midday","color":"dark_green"}','{"text":"Closed rest day","color":"dark_red"}']}}
setblock ~11 ~1 ~0 minecraft:bell[attachment=floor,facing=south]
setblock ~5 ~1 ~0 minecraft:potted_poppy
setblock ~9 ~1 ~0 minecraft:potted_dandelion
setblock ~17 ~1 ~0 minecraft:potted_blue_orchid
setblock ~21 ~1 ~0 minecraft:potted_allium
fill ~2 ~ ~5 ~4 ~ ~10 minecraft:red_terracotta
setblock ~2 ~1 ~5 minecraft:oak_fence
setblock ~4 ~1 ~5 minecraft:oak_fence
setblock ~2 ~1 ~8 minecraft:oak_fence
setblock ~4 ~1 ~8 minecraft:oak_fence
fill ~2 ~2 ~5 ~4 ~2 ~8 minecraft:red_wool
fill ~2 ~3 ~5 ~4 ~3 ~8 minecraft:red_carpet
setblock ~3 ~3 ~6 minecraft:red_wool
setblock ~3 ~2 ~6 minecraft:lantern[hanging=true]
setblock ~3 ~1 ~5 minecraft:barrel[facing=north]
setblock ~3 ~1 ~4 minecraft:stone_button[facing=north]
setblock ~2 ~1 ~4 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Loaf","color":"red","bold":true}','{"text":"4 bread","color":"black"}','{"text":"1 emerald","color":"dark_green"}','{"text":""}']}}
setblock ~2 ~1 ~6 minecraft:composter
setblock ~4 ~2 ~9 minecraft:red_wall_banner[facing=south]
setblock ~3 ~1 ~9 minecraft:red_bed[facing=south,part=foot]
setblock ~3 ~1 ~10 minecraft:red_bed[facing=south,part=head]
summon minecraft:villager ~3 ~1 ~7 {Tags:["lookout.seller","lookout.s0"],NoAI:1b,PersistenceRequired:1b,CustomNameVisible:1b,Rotation:[180.0f,0.0f],CustomName:{text:"Baker",color:"red"},VillagerData:{type:"minecraft:plains",profession:"minecraft:farmer",level:2}}
scoreboard players set @n[type=minecraft:villager,tag=lookout.s0] lookout.type 0
summon minecraft:marker ~3 ~1 ~7 {Tags:["lookout.spot","lookout.p0"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.p0] lookout.type 0
summon minecraft:marker ~3 ~1 ~4 {Tags:["lookout.stall","lookout.b0"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.b0] lookout.type 0
fill ~6 ~ ~5 ~8 ~ ~10 minecraft:orange_terracotta
setblock ~6 ~1 ~5 minecraft:oak_fence
setblock ~8 ~1 ~5 minecraft:oak_fence
setblock ~6 ~1 ~8 minecraft:oak_fence
setblock ~8 ~1 ~8 minecraft:oak_fence
fill ~6 ~2 ~5 ~8 ~2 ~8 minecraft:orange_wool
fill ~6 ~3 ~5 ~8 ~3 ~8 minecraft:orange_carpet
setblock ~7 ~3 ~6 minecraft:orange_wool
setblock ~7 ~2 ~6 minecraft:lantern[hanging=true]
setblock ~7 ~1 ~5 minecraft:barrel[facing=north]
setblock ~7 ~1 ~4 minecraft:stone_button[facing=north]
setblock ~6 ~1 ~4 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Glow","color":"gold","bold":true}','{"text":"1 lantern","color":"black"}','{"text":"3 emeralds","color":"dark_green"}','{"text":""}']}}
setblock ~6 ~1 ~6 minecraft:grindstone[facing=north]
setblock ~8 ~2 ~9 minecraft:orange_wall_banner[facing=south]
setblock ~7 ~1 ~9 minecraft:orange_bed[facing=south,part=foot]
setblock ~7 ~1 ~10 minecraft:orange_bed[facing=south,part=head]
summon minecraft:villager ~7 ~1 ~7 {Tags:["lookout.seller","lookout.s1"],NoAI:1b,PersistenceRequired:1b,CustomNameVisible:1b,Rotation:[180.0f,0.0f],CustomName:{text:"Lamplighter",color:"gold"},VillagerData:{type:"minecraft:plains",profession:"minecraft:toolsmith",level:2}}
scoreboard players set @n[type=minecraft:villager,tag=lookout.s1] lookout.type 1
summon minecraft:marker ~7 ~1 ~7 {Tags:["lookout.spot","lookout.p1"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.p1] lookout.type 1
summon minecraft:marker ~7 ~1 ~4 {Tags:["lookout.stall","lookout.b1"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.b1] lookout.type 1
fill ~10 ~ ~5 ~12 ~ ~10 minecraft:yellow_terracotta
setblock ~10 ~1 ~5 minecraft:oak_fence
setblock ~12 ~1 ~5 minecraft:oak_fence
setblock ~10 ~1 ~8 minecraft:oak_fence
setblock ~12 ~1 ~8 minecraft:oak_fence
fill ~10 ~2 ~5 ~12 ~2 ~8 minecraft:yellow_wool
fill ~10 ~3 ~5 ~12 ~3 ~8 minecraft:yellow_carpet
setblock ~11 ~3 ~6 minecraft:yellow_wool
setblock ~11 ~2 ~6 minecraft:lantern[hanging=true]
setblock ~11 ~1 ~5 minecraft:barrel[facing=north]
setblock ~11 ~1 ~4 minecraft:stone_button[facing=north]
setblock ~10 ~1 ~4 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Blooms","color":"yellow","bold":true}','{"text":"6 poppies","color":"black"}','{"text":"1 emerald","color":"dark_green"}','{"text":""}']}}
setblock ~10 ~1 ~6 minecraft:brewing_stand
setblock ~12 ~2 ~9 minecraft:yellow_wall_banner[facing=south]
setblock ~11 ~1 ~9 minecraft:yellow_bed[facing=south,part=foot]
setblock ~11 ~1 ~10 minecraft:yellow_bed[facing=south,part=head]
summon minecraft:villager ~11 ~1 ~7 {Tags:["lookout.seller","lookout.s2"],NoAI:1b,PersistenceRequired:1b,CustomNameVisible:1b,Rotation:[180.0f,0.0f],CustomName:{text:"Florist",color:"yellow"},VillagerData:{type:"minecraft:plains",profession:"minecraft:cleric",level:2}}
scoreboard players set @n[type=minecraft:villager,tag=lookout.s2] lookout.type 2
summon minecraft:marker ~11 ~1 ~7 {Tags:["lookout.spot","lookout.p2"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.p2] lookout.type 2
summon minecraft:marker ~11 ~1 ~4 {Tags:["lookout.stall","lookout.b2"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.b2] lookout.type 2
fill ~14 ~ ~5 ~16 ~ ~10 minecraft:lime_terracotta
setblock ~14 ~1 ~5 minecraft:oak_fence
setblock ~16 ~1 ~5 minecraft:oak_fence
setblock ~14 ~1 ~8 minecraft:oak_fence
setblock ~16 ~1 ~8 minecraft:oak_fence
fill ~14 ~2 ~5 ~16 ~2 ~8 minecraft:lime_wool
fill ~14 ~3 ~5 ~16 ~3 ~8 minecraft:lime_carpet
setblock ~15 ~3 ~6 minecraft:lime_wool
setblock ~15 ~2 ~6 minecraft:lantern[hanging=true]
setblock ~15 ~1 ~5 minecraft:barrel[facing=north]
setblock ~15 ~1 ~4 minecraft:stone_button[facing=north]
setblock ~14 ~1 ~4 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Garden","color":"green","bold":true}','{"text":"8 carrots","color":"black"}','{"text":"1 emerald","color":"dark_green"}','{"text":""}']}}
setblock ~14 ~1 ~6 minecraft:composter
setblock ~16 ~2 ~9 minecraft:lime_wall_banner[facing=south]
setblock ~15 ~1 ~9 minecraft:lime_bed[facing=south,part=foot]
setblock ~15 ~1 ~10 minecraft:lime_bed[facing=south,part=head]
summon minecraft:villager ~15 ~1 ~7 {Tags:["lookout.seller","lookout.s3"],NoAI:1b,PersistenceRequired:1b,CustomNameVisible:1b,Rotation:[180.0f,0.0f],CustomName:{text:"Gardener",color:"green"},VillagerData:{type:"minecraft:plains",profession:"minecraft:farmer",level:2}}
scoreboard players set @n[type=minecraft:villager,tag=lookout.s3] lookout.type 3
summon minecraft:marker ~15 ~1 ~7 {Tags:["lookout.spot","lookout.p3"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.p3] lookout.type 3
summon minecraft:marker ~15 ~1 ~4 {Tags:["lookout.stall","lookout.b3"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.b3] lookout.type 3
fill ~18 ~ ~5 ~20 ~ ~10 minecraft:light_blue_terracotta
setblock ~18 ~1 ~5 minecraft:oak_fence
setblock ~20 ~1 ~5 minecraft:oak_fence
setblock ~18 ~1 ~8 minecraft:oak_fence
setblock ~20 ~1 ~8 minecraft:oak_fence
fill ~18 ~2 ~5 ~20 ~2 ~8 minecraft:light_blue_wool
fill ~18 ~3 ~5 ~20 ~3 ~8 minecraft:light_blue_carpet
setblock ~19 ~3 ~6 minecraft:light_blue_wool
setblock ~19 ~2 ~6 minecraft:lantern[hanging=true]
setblock ~19 ~1 ~5 minecraft:barrel[facing=north]
setblock ~19 ~1 ~4 minecraft:stone_button[facing=north]
setblock ~18 ~1 ~4 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Honey","color":"aqua","bold":true}','{"text":"1 bottle","color":"black"}','{"text":"2 emeralds","color":"dark_green"}','{"text":""}']}}
setblock ~18 ~1 ~6 minecraft:smoker[facing=north]
setblock ~20 ~2 ~9 minecraft:light_blue_wall_banner[facing=south]
setblock ~19 ~1 ~9 minecraft:light_blue_bed[facing=south,part=foot]
setblock ~19 ~1 ~10 minecraft:light_blue_bed[facing=south,part=head]
summon minecraft:villager ~19 ~1 ~7 {Tags:["lookout.seller","lookout.s4"],NoAI:1b,PersistenceRequired:1b,CustomNameVisible:1b,Rotation:[180.0f,0.0f],CustomName:{text:"Beekeeper",color:"aqua"},VillagerData:{type:"minecraft:plains",profession:"minecraft:butcher",level:2}}
scoreboard players set @n[type=minecraft:villager,tag=lookout.s4] lookout.type 4
summon minecraft:marker ~19 ~1 ~7 {Tags:["lookout.spot","lookout.p4"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.p4] lookout.type 4
summon minecraft:marker ~19 ~1 ~4 {Tags:["lookout.stall","lookout.b4"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.b4] lookout.type 4
fill ~22 ~ ~5 ~24 ~ ~10 minecraft:purple_terracotta
setblock ~22 ~1 ~5 minecraft:oak_fence
setblock ~24 ~1 ~5 minecraft:oak_fence
setblock ~22 ~1 ~8 minecraft:oak_fence
setblock ~24 ~1 ~8 minecraft:oak_fence
fill ~22 ~2 ~5 ~24 ~2 ~8 minecraft:purple_wool
fill ~22 ~3 ~5 ~24 ~3 ~8 minecraft:purple_carpet
setblock ~23 ~3 ~6 minecraft:purple_wool
setblock ~23 ~2 ~6 minecraft:lantern[hanging=true]
setblock ~23 ~1 ~5 minecraft:barrel[facing=north]
setblock ~23 ~1 ~4 minecraft:stone_button[facing=north]
setblock ~22 ~1 ~4 minecraft:oak_wall_sign[facing=north]{front_text:{color:"black",has_glowing_text:0b,messages:['{"text":"Pages","color":"dark_purple","bold":true}','{"text":"1 book","color":"black"}','{"text":"2 emeralds","color":"dark_green"}','{"text":""}']}}
setblock ~22 ~1 ~6 minecraft:lectern[facing=north]
setblock ~24 ~2 ~9 minecraft:purple_wall_banner[facing=south]
setblock ~23 ~1 ~9 minecraft:purple_bed[facing=south,part=foot]
setblock ~23 ~1 ~10 minecraft:purple_bed[facing=south,part=head]
summon minecraft:villager ~23 ~1 ~7 {Tags:["lookout.seller","lookout.s5"],NoAI:1b,PersistenceRequired:1b,CustomNameVisible:1b,Rotation:[180.0f,0.0f],CustomName:{text:"Bookkeeper",color:"dark_purple"},VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:2}}
scoreboard players set @n[type=minecraft:villager,tag=lookout.s5] lookout.type 5
summon minecraft:marker ~23 ~1 ~7 {Tags:["lookout.spot","lookout.p5"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.p5] lookout.type 5
summon minecraft:marker ~23 ~1 ~4 {Tags:["lookout.stall","lookout.b5"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.b5] lookout.type 5
summon minecraft:marker ~13 ~1 ~2 {Tags:["lookout.shop"]}
tellraw @a {"text":"Shop Lane is pitched. Spend emeralds at the counters. The sign says the hours.","color":"gold"}
playsound minecraft:block.bell.use block @a ~13 ~2 ~2 1 1
