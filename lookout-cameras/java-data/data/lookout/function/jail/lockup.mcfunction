execute store result score #held lookout.var if entity @e[type=minecraft:villager,tag=lookout.inmate,distance=..12]
execute if score #held lookout.var matches 5.. unless entity @s[tag=lookout.fulltold] run tellraw @a[tag=lookout.officer] {"text":"The cell already holds five. Press Release, then bring this villager back.","color":"gray"}
execute if score #held lookout.var matches 5.. run tag @s add lookout.fulltold
execute if score #held lookout.var matches 5.. run return 0
tag @s remove lookout.arrested
tag @s remove lookout.fulltold
tag @s add lookout.inmate
data merge entity @s {NoAI:0b,Invulnerable:1b,PersistenceRequired:1b}
scoreboard players set @s lookout.cuff 0
scoreboard players set @a[tag=lookout.officer] lookout.cuff 0
execute if score #held lookout.var matches 0 at @n[type=minecraft:marker,tag=lookout.cell,distance=..12] run tp @s ~-1.2 ~ ~0.5
execute if score #held lookout.var matches 1 at @n[type=minecraft:marker,tag=lookout.cell,distance=..12] run tp @s ~1.2 ~ ~0.5
execute if score #held lookout.var matches 2 at @n[type=minecraft:marker,tag=lookout.cell,distance=..12] run tp @s ~-1.2 ~ ~-0.8
execute if score #held lookout.var matches 3 at @n[type=minecraft:marker,tag=lookout.cell,distance=..12] run tp @s ~1.2 ~ ~-0.8
execute if score #held lookout.var matches 4 at @n[type=minecraft:marker,tag=lookout.cell,distance=..12] run tp @s ~ ~ ~1.2
execute at @n[type=minecraft:marker,tag=lookout.cell,distance=..12] run setblock ~ ~ ~-3 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute at @n[type=minecraft:marker,tag=lookout.cell,distance=..12] run setblock ~ ~1 ~-3 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
playsound minecraft:block.iron_door.close block @a ~ ~ ~ 0.8 0.6
tellraw @a[tag=lookout.officer] [{"selector":"@s","color":"yellow"},{"text":" is in the cell.","color":"gold"}]
execute as @a[tag=lookout.officer,limit=1] at @s run function lookout:jail/mutter
execute if entity @s[tag=lookout.bandit] run scoreboard players set @s lookout.term 1200
execute if entity @s[tag=lookout.bandit] run tellraw @a[tag=lookout.officer] {"text":"The bandit stays in the cell until he becomes a normal villager. That takes about a minute.","color":"gold"}
