execute if entity @e[type=minecraft:villager,tag=lookout.inmate,distance=..8] unless entity @s[tag=lookout.fulltold] run tellraw @a[tag=lookout.officer] {"text":"The cell is full. Press Release, then bring this villager back.","color":"gray"}
execute if entity @e[type=minecraft:villager,tag=lookout.inmate,distance=..8] run tag @s add lookout.fulltold
execute if entity @e[type=minecraft:villager,tag=lookout.inmate,distance=..8] run return 0
tp @s @n[type=minecraft:marker,tag=lookout.cell,distance=..6]
tag @s remove lookout.arrested
tag @s remove lookout.fulltold
tag @s add lookout.inmate
data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b}
scoreboard players set @s lookout.cuff 0
scoreboard players set @a[tag=lookout.officer] lookout.cuff 0
playsound minecraft:block.iron_door.close block @a ~ ~ ~ 0.8 0.6
tellraw @a[tag=lookout.officer] [{"selector":"@s","color":"yellow"},{"text":" is in the cell.","color":"gold"}]
