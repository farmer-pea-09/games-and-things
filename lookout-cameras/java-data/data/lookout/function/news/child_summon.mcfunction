summon minecraft:villager ~ ~ ~ {Tags:["lookout.guide","lookout.thisguide"],Silent:1b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,IsBaby:0b,Age:1,CanPickUpLoot:0b,CustomNameVisible:0b,Team:"lookout.nocol",VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:1}}
scoreboard players operation @e[type=minecraft:villager,tag=lookout.thisguide,limit=1] lookout.kid = #id lookout.kid
attribute @e[type=minecraft:villager,tag=lookout.thisguide,limit=1] minecraft:scale base set 0.05
