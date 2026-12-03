particle minecraft:electric_spark ~ ~0.15 ~ 0.25 0.02 0.25 0.01 2 force
effect give @e[type=#lookout:threat,tag=!lookout.tamed,distance=..1.3] minecraft:slowness 2 3 true
effect give @e[type=#lookout:threat,tag=!lookout.tamed,distance=..1.3] minecraft:glowing 2 0 true
data modify storage lookout:sec who set from entity @s item.components."minecraft:custom_data".owner
execute as @a[distance=..1.3,gamemode=!spectator] run function lookout:secure/plate_player
