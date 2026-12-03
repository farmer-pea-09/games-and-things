scoreboard players set #pop lookout.var 0
execute as @e[type=minecraft:villager,distance=..48,tag=!lookout.mayor,tag=!lookout.guide,tag=!lookout.child] run scoreboard players add #pop lookout.var 1
execute unless score #pop lookout.var matches 2.. run return 0
execute at @n[type=minecraft:villager,distance=..48,tag=!lookout.mayor,tag=!lookout.guide,tag=!lookout.child] if entity @e[tag=lookout.mayor,distance=..128] run return 0
tag @s add lookout.mayorwait
execute at @n[type=minecraft:villager,distance=..48,tag=!lookout.mayor,tag=!lookout.guide,tag=!lookout.child] run function lookout:news/mayor_seek
tag @s remove lookout.mayorwait
