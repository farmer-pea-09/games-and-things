tag @s add lookout.wide
execute positioned ~-3 ~-1 ~-5 run function lookout:jail/build_room
execute positioned ~-3 ~-1 ~-5 as @e[type=minecraft:marker,tag=lookout.release,distance=..12] run tp @s ~9 ~2 ~6
execute positioned ~-3 ~-1 ~-5 run tp @s ~4 ~1 ~7
tellraw @a[distance=..32] {"text":"The cell is bigger. It can hold five villagers.","color":"gold"}
