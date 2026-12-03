scoreboard players set #pop lookout.var 0
execute as @e[type=minecraft:villager,distance=..48,tag=!lookout.keeper,tag=!lookout.ward,tag=!lookout.child,tag=!lookout.mayor,tag=!lookout.guide] run scoreboard players add #pop lookout.var 1
execute unless score #pop lookout.var matches 2.. run return 0
execute as @e[type=minecraft:marker,tag=lookout.orphanage,tag=!lookout.yard,distance=..96] at @s run function lookout:news/orphan_refresh
execute at @n[type=minecraft:villager,distance=..48,tag=!lookout.keeper,tag=!lookout.ward,tag=!lookout.child,tag=!lookout.guide] if entity @e[tag=lookout.yard,distance=..96] run return 0
tag @s add lookout.mayorwait
execute at @n[type=minecraft:villager,distance=..48,tag=!lookout.keeper,tag=!lookout.ward,tag=!lookout.child,tag=!lookout.guide] run function lookout:news/orphan_seek
tag @s remove lookout.mayorwait
