tag @s add lookout.passer
scoreboard players set #found lookout.var 0
execute at @s as @e[type=minecraft:item_display,tag=lookout.lock,distance=..8,sort=nearest,limit=1] at @s run function lookout:secure/lock_open
execute if score #found lookout.var matches 0 run tellraw @s {"text":"No door lock within 8 blocks.","color":"red"}
tag @s remove lookout.passer
