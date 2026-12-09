scoreboard players set #pop lookout.var 0
execute as @e[type=minecraft:villager,distance=..48,tag=!lookout.keeper,tag=!lookout.ward,tag=!lookout.child,tag=!lookout.mayor,tag=!lookout.guide,tag=!lookout.inmate,tag=!lookout.seller] run scoreboard players add #pop lookout.var 1
execute unless score #pop lookout.var matches 2.. run return 0
execute at @n[type=minecraft:villager,distance=..48,tag=!lookout.keeper,tag=!lookout.ward,tag=!lookout.child,tag=!lookout.guide,tag=!lookout.inmate,tag=!lookout.seller] if entity @e[tag=lookout.jail,distance=..96] run return 0
tag @s add lookout.mayorwait
execute at @n[type=minecraft:villager,distance=..48,tag=!lookout.keeper,tag=!lookout.ward,tag=!lookout.child,tag=!lookout.guide,tag=!lookout.inmate,tag=!lookout.seller] run function lookout:jail/seek
tag @s remove lookout.mayorwait
