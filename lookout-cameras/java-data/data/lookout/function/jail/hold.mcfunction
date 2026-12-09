execute if entity @s[nbt={NoAI:1b}] run data merge entity @s {NoAI:0b,Invulnerable:1b,PersistenceRequired:1b}
execute unless entity @e[type=minecraft:marker,tag=lookout.cell,distance=..4] run tp @s @n[type=minecraft:marker,tag=lookout.cell,distance=..48]
