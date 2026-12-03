$tellraw @s [{"selector":"@n[type=minecraft:villager,tag=!lookout.guide,distance=..16]","color":"green"},{"text":": ","color":"green"},{"text":"$(msg)","color":"$(color)"}]
execute as @n[type=minecraft:villager,tag=!lookout.guide,distance=..16] at @s run function lookout:news/bubble with storage lookout:news
