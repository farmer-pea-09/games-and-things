function lookout:oven/clear_spot
execute unless block ~ ~ ~ #minecraft:air run setblock ~ ~ ~ minecraft:air
execute unless block ~ ~1 ~ #minecraft:air run setblock ~ ~1 ~ minecraft:air
execute if block ~ ~-1 ~ #minecraft:air run setblock ~ ~-1 ~ minecraft:smooth_sandstone
execute if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:smooth_sandstone
scoreboard players set #spot lookout.var 1
summon minecraft:marker ~ ~ ~ {Tags:["lookout.delivery"]}
summon minecraft:villager ~ ~ ~ {Tags:["lookout.diner"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,CustomNameVisible:1b,CustomName:{text:"Neighbor",color:"gold"},VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:1}}
