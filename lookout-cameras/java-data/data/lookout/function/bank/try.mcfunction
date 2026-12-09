execute if entity @e[type=minecraft:marker,tag=lookout.bank,distance=..20] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.shop,distance=..24] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.jail,distance=..12] run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.mayor,distance=..14] run return 0
execute if entity @a[distance=..5] run return 0
execute if block ~4 ~-1 ~3 minecraft:bedrock run return 0
scoreboard players set #bank lookout.var 1
function lookout:bank/build
