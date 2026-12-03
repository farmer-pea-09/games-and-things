execute if entity @e[type=minecraft:villager,tag=lookout.child,distance=..16] run tag @s add lookout.yard
execute if entity @s[tag=lookout.yard] run return 0
execute positioned ~-4 ~-1 ~-3 run kill @e[type=minecraft:villager,tag=lookout.orphanage,distance=..14,tag=!lookout.child]
execute positioned ~-4 ~-1 ~-3 run function lookout:news/orphan_build
kill @s
