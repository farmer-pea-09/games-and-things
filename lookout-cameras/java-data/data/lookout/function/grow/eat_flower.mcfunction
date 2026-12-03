execute if entity @s[tag=lookout.fedflower] run return 0
tag @s add lookout.fedflower
setblock ~ ~ ~ minecraft:air
particle minecraft:happy_villager ~ ~0.3 ~ 0.25 0.25 0.25 0 8
playsound minecraft:entity.generic.eat neutral @a ~ ~ ~ 0.7 1.1
playsound minecraft:entity.cat.purr neutral @a ~ ~ ~ 0.6 1.2
tellraw @a[tag=lookout.gardener,limit=1] {"text":"The torchflower is eaten. They stay with you like a cat.","color":"gold"}
scoreboard players set #ate lookout.var 1
execute unless entity @s[type=minecraft:cat] run function lookout:grow/become_cat
