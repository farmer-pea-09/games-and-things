function lookout:grow/id
tag @s add lookout.collaruser
scoreboard players set #ok lookout.var 0
execute as @n[distance=..5,type=!minecraft:player,type=!minecraft:item,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:block_display,type=!minecraft:interaction,type=!minecraft:marker,type=!minecraft:experience_orb,type=!minecraft:arrow,type=!minecraft:armor_stand] run function lookout:tame/try
execute if score #ok lookout.var matches 0 run tellraw @s [{"text":"Hold the collar up to a mob. ","color":"gold"},{"text":"A dye in your off hand colors it. Craft a name tag with paper and an iron nugget.","color":"gray"}]
tag @s remove lookout.collaruser
