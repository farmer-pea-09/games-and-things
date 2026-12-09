execute if entity @e[type=minecraft:marker,tag=lookout.oven,distance=..18] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.shop,distance=..24] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.bank,distance=..16] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.jail,distance=..14] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.mayor,distance=..14] run return 0
execute if entity @a[distance=..5] run return 0
execute if block ~5 ~-1 ~4 minecraft:bedrock run return 0
scoreboard players set #oven lookout.var 1
function lookout:oven/build
