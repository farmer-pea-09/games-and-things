scoreboard players operation #id lookout.pet = @s lookout.pet
execute as @e[type=minecraft:item_display,tag=lookout.veg5] if score @s lookout.pet = #id lookout.pet run tag @s add lookout.shown
execute at @s rotated ~ 0 as @e[type=minecraft:item_display,tag=lookout.shown,limit=1] run tp @s ~ ~0.5 ~ ~ ~
tag @e[type=minecraft:item_display,tag=lookout.shown] remove lookout.shown
