execute at @n[type=minecraft:marker,tag=lookout.vault] run setblock ~-1 ~ ~ minecraft:air
execute at @n[type=minecraft:marker,tag=lookout.vault] run setblock ~1 ~ ~ minecraft:air
execute at @n[type=minecraft:marker,tag=lookout.vault] run setblock ~-1 ~ ~-1 minecraft:air
execute at @n[type=minecraft:marker,tag=lookout.vault] run setblock ~1 ~ ~-1 minecraft:air
execute at @n[type=minecraft:marker,tag=lookout.vault] run particle minecraft:happy_villager ~ ~0.5 ~ 0.6 0.4 0.6 0 16
tag @s add lookout.loot
playsound minecraft:block.amethyst_block.break block @a ~ ~ ~ 1 0.7
tellraw @a {"text":"The bandit is robbing the bank. Catch him with the handcuffs.","color":"red"}
