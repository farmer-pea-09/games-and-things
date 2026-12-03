tag @e[tag=lookout.target] remove lookout.target
tag @s add lookout.passer
scoreboard players set #fired lookout.var 0
execute at @s as @e[type=minecraft:item_display,tag=lookout.turret,distance=..48,sort=nearest,limit=1] at @s run function lookout:secure/turret_fire
execute if score #fired lookout.var matches 0 run tellraw @s {"text":"No aim turret within 48 blocks.","color":"red"}
tag @s remove lookout.passer
kill @e[type=minecraft:marker,tag=lookout.mark]
