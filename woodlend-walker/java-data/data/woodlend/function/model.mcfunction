scoreboard players operation #id woodlend.id = @s woodlend.id
execute as @e[type=minecraft:wolf,tag=woodlend] if score @s woodlend.id = #id woodlend.id run tag @s add woodlend.link
execute unless entity @e[type=minecraft:wolf,tag=woodlend.link,limit=1] at @s as @n[type=minecraft:wolf,tag=woodlend,distance=..6] run tag @s add woodlend.link
execute if entity @e[type=minecraft:wolf,tag=woodlend.link,limit=1] run scoreboard players operation @s woodlend.id = @n[type=minecraft:wolf,tag=woodlend.link] woodlend.id
execute unless entity @e[type=minecraft:wolf,tag=woodlend.link,limit=1] run return run kill @s
execute if data entity @s {item:{components:{"minecraft:item_model":"woodlend:potato"}}} at @n[type=minecraft:wolf,tag=woodlend.link] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"woodlend:snowman"}}} at @n[type=minecraft:wolf,tag=woodlend.link] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if entity @s[tag=woodlend.sister] at @n[type=minecraft:wolf,tag=woodlend.link] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"woodlend:elf"}}} at @n[type=minecraft:wolf,tag=woodlend.link] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"woodlend:brother"}}} at @n[type=minecraft:wolf,tag=woodlend.link] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute unless data entity @s {item:{components:{"minecraft:item_model":"woodlend:potato"}}} unless data entity @s {item:{components:{"minecraft:item_model":"woodlend:snowman"}}} unless data entity @s {item:{components:{"minecraft:item_model":"woodlend:elf"}}} unless data entity @s {item:{components:{"minecraft:item_model":"woodlend:brother"}}} at @n[type=minecraft:wolf,tag=woodlend.link] rotated ~-90 0 run tp @s ~ ~0.5 ~ ~ ~
tag @e[type=minecraft:wolf,tag=woodlend.link] remove woodlend.link
