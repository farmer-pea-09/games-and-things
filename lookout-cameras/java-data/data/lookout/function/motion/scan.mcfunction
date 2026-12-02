scoreboard players set #motion lookout.var 0
execute as @e[type=minecraft:item_display,tag=lookout.display] at @s run function lookout:motion/near
