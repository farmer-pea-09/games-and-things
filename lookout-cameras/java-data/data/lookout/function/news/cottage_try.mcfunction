execute if entity @a[dx=5,dy=4,dz=4] run return 0
execute if entity @e[type=minecraft:villager,tag=!lookout.child,tag=!lookout.guide,dx=5,dy=4,dz=4] run return 0
execute if block ~2 ~-1 ~2 #minecraft:air run return 0
execute if block ~2 ~-1 ~2 minecraft:water run return 0
execute if block ~2 ~-1 ~2 minecraft:lava run return 0
execute if block ~2 ~-1 ~2 minecraft:bedrock run return 0
scoreboard players set #open lookout.var 0
execute if block ~2 ~ ~2 #minecraft:air run scoreboard players set #open lookout.var 1
execute if block ~2 ~ ~2 #minecraft:leaves run scoreboard players set #open lookout.var 1
execute if block ~2 ~ ~2 minecraft:short_grass run scoreboard players set #open lookout.var 1
execute if block ~2 ~ ~2 minecraft:snow run scoreboard players set #open lookout.var 1
execute unless score #open lookout.var matches 1 run return 0
execute if block ~2 ~1 ~2 #minecraft:beds run return 0
execute if block ~2 ~1 ~2 #minecraft:doors run return 0
execute if block ~2 ~1 ~2 minecraft:chest run return 0
scoreboard players set #built lookout.var 1
function lookout:news/cottage_build
