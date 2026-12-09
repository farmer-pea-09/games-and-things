execute if entity @e[tag=lookout.mayor,distance=..8] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.jail,distance=..16] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.yard,distance=..12] run return 0
execute if entity @a[dx=8,dy=4,dz=10] run return 0
execute if entity @e[type=minecraft:villager,dx=8,dy=4,dz=10] run return 0
execute if block ~3 ~-1 ~3 #minecraft:air run return 0
execute if block ~3 ~-1 ~3 minecraft:water run return 0
execute if block ~3 ~-1 ~3 minecraft:lava run return 0
execute if block ~3 ~-1 ~3 minecraft:bedrock run return 0
scoreboard players set #open lookout.var 0
execute if block ~3 ~ ~3 #minecraft:air run scoreboard players set #open lookout.var 1
execute if block ~3 ~ ~3 #minecraft:leaves run scoreboard players set #open lookout.var 1
execute if block ~3 ~ ~3 minecraft:short_grass run scoreboard players set #open lookout.var 1
execute if block ~3 ~ ~3 minecraft:tall_grass run scoreboard players set #open lookout.var 1
execute if block ~3 ~ ~3 minecraft:fern run scoreboard players set #open lookout.var 1
execute if block ~3 ~ ~3 minecraft:snow run scoreboard players set #open lookout.var 1
execute unless score #open lookout.var matches 1 run return 0
execute if block ~3 ~1 ~3 #minecraft:beds run return 0
execute if block ~3 ~1 ~3 #minecraft:doors run return 0
execute if block ~3 ~1 ~3 minecraft:chest run return 0
scoreboard players set #built lookout.var 1
function lookout:jail/build
