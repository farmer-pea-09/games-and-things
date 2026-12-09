data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b}
tellraw @a[distance=..24] {"text":"You opened the door too soon. The bandit runs again.","color":"red"}
playsound minecraft:entity.villager.no neutral @a ~ ~ ~ 1 0.8
