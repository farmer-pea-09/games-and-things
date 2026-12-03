execute if entity @a[dx=10,dy=6,dz=8] run return 0
execute if entity @e[type=minecraft:villager,dx=10,dy=6,dz=8] run return 0
execute if block ~5 ~-1 ~4 #minecraft:air run return 0
execute if block ~5 ~-1 ~4 minecraft:water run return 0
execute if block ~5 ~-1 ~4 minecraft:lava run return 0
execute if block ~5 ~-1 ~4 minecraft:bedrock run return 0
scoreboard players set #open lookout.var 0
execute if block ~5 ~ ~4 #minecraft:air run scoreboard players set #open lookout.var 1
execute if block ~5 ~ ~4 #minecraft:leaves run scoreboard players set #open lookout.var 1
execute if block ~5 ~ ~4 minecraft:short_grass run scoreboard players set #open lookout.var 1
execute if block ~5 ~ ~4 minecraft:tall_grass run scoreboard players set #open lookout.var 1
execute if block ~5 ~ ~4 minecraft:fern run scoreboard players set #open lookout.var 1
execute if block ~5 ~ ~4 minecraft:snow run scoreboard players set #open lookout.var 1
execute unless score #open lookout.var matches 1 run return 0
execute if block ~5 ~1 ~4 #minecraft:beds run return 0
execute if block ~5 ~1 ~4 #minecraft:doors run return 0
execute if block ~5 ~1 ~4 minecraft:chest run return 0
execute if block ~1 ~1 ~1 minecraft:chest run return 0
execute if block ~9 ~1 ~7 minecraft:chest run return 0
execute if block ~1 ~1 ~1 #minecraft:beds run return 0
execute if block ~9 ~1 ~7 #minecraft:beds run return 0
scoreboard players set #built lookout.var 1
function lookout:news/mayor_build
