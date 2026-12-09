execute if block ~ ~-1 ~ #minecraft:air run return 0
execute if block ~ ~-1 ~ minecraft:water run return 0
execute if block ~ ~-1 ~ minecraft:lava run return 0
execute if entity @a[distance=..2] run return 0
function lookout:oven/clear_spot
execute unless block ~ ~ ~ #minecraft:air run return 0
execute unless block ~ ~1 ~ #minecraft:air run return 0
scoreboard players set #spot lookout.var 1
summon minecraft:marker ~ ~ ~ {Tags:["lookout.delivery"]}
summon minecraft:villager ~ ~ ~ {Tags:["lookout.diner"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,CustomNameVisible:1b,CustomName:{text:"Neighbor",color:"gold"},VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:1}}
