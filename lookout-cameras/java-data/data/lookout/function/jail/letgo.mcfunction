tag @s remove lookout.inmate
tag @s remove lookout.arrested
tag @s remove lookout.fulltold
data merge entity @s {NoAI:0b,Invulnerable:0b,PersistenceRequired:1b}
scoreboard players set @s lookout.cuff 0
execute at @n[type=minecraft:marker,tag=lookout.cell,distance=..8] run tp @s ~ ~ ~-6
playsound minecraft:block.iron_door.open block @a ~ ~ ~ 0.8 1
tellraw @a[distance=..16] [{"selector":"@s","color":"yellow"},{"text":" is released.","color":"green"}]
