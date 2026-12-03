scoreboard players set #beam lookout.var 0
execute as @e[type=minecraft:item_display,tag=lookout.beamsrc] at @s run function lookout:secure/beam_from
execute as @e[type=minecraft:item_display,tag=lookout.plate] at @s run function lookout:secure/plate_scan
