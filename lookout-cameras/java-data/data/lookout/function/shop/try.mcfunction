execute if entity @e[type=minecraft:marker,tag=lookout.shop,distance=..36] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.oven,distance=..24] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.bank,distance=..22] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.jail,distance=..20] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.mayor,distance=..18] run return 0
execute if entity @a[distance=..6] run return 0
execute if block ~13 ~-1 ~2 minecraft:bedrock run return 0
scoreboard players set #shop lookout.var 1
function lookout:shop/build
