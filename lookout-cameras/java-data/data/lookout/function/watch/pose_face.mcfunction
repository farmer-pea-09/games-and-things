$execute as @e[type=minecraft:item_display,tag=lookout.display] if score @s lookout.id = #id lookout.id at @s run tp @s ~ ~ ~ $(fyaw) $(fpitch)
