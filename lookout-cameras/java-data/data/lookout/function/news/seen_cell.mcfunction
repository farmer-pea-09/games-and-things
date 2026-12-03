execute unless block ~ ~ ~ #minecraft:beds run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.home,distance=..1.2] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.pending,distance=..1.2] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.seenbed,distance=..1.2] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["lookout.seenbed"]}
