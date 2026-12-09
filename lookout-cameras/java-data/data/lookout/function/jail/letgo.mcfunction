tag @s remove lookout.inmate
tag @s remove lookout.arrested
tag @s remove lookout.fulltold
data merge entity @s {NoAI:0b,Invulnerable:0b,PersistenceRequired:1b}
scoreboard players set @s lookout.cuff 0
execute at @n[type=minecraft:marker,tag=lookout.cell,distance=..16] run tp @s ~ ~ ~-8
playsound minecraft:block.iron_door.open block @a ~ ~ ~ 0.8 1
tellraw @a[distance=..16] [{"selector":"@s","color":"yellow"},{"text":" is released.","color":"green"}]
execute if entity @s[tag=lookout.bandit] run function lookout:bank/escaped
execute if entity @s[tag=!lookout.bandit] run tag @s add lookout.talker
execute if entity @s[tag=!lookout.bandit] run function lookout:jail/thanks
execute if entity @s[tag=!lookout.bandit] run tag @s remove lookout.talker
