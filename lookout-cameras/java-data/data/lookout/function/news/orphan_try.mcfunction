execute if entity @e[tag=lookout.mayor,distance=..8] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.yard,distance=..12] run return 0
execute if entity @a[dx=12,dy=5,dz=9] run return 0
execute if entity @e[type=minecraft:villager,dx=12,dy=5,dz=9] run return 0
execute if block ~6 ~-1 ~6 #minecraft:air run return 0
execute if block ~6 ~-1 ~6 minecraft:water run return 0
execute if block ~6 ~-1 ~6 minecraft:lava run return 0
execute if block ~6 ~-1 ~6 minecraft:bedrock run return 0
scoreboard players set #open lookout.var 0
execute if block ~6 ~ ~6 #minecraft:air run scoreboard players set #open lookout.var 1
execute if block ~6 ~ ~6 #minecraft:leaves run scoreboard players set #open lookout.var 1
execute if block ~6 ~ ~6 minecraft:short_grass run scoreboard players set #open lookout.var 1
execute if block ~6 ~ ~6 minecraft:tall_grass run scoreboard players set #open lookout.var 1
execute if block ~6 ~ ~6 minecraft:fern run scoreboard players set #open lookout.var 1
execute if block ~6 ~ ~6 minecraft:snow run scoreboard players set #open lookout.var 1
execute unless score #open lookout.var matches 1 run return 0
execute if block ~6 ~1 ~6 #minecraft:beds run return 0
execute if block ~6 ~1 ~6 #minecraft:doors run return 0
execute if block ~6 ~1 ~6 minecraft:chest run return 0
scoreboard players set #built lookout.var 1
function lookout:news/orphan_build
