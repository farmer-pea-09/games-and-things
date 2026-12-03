tag @s remove lookout.sit
data merge entity @s {NoAI:0b}
particle minecraft:poof ~ ~0.3 ~ 0.15 0.1 0.15 0 8
playsound minecraft:entity.villager.yes neutral @a[tag=lookout.sitter] ~ ~ ~ 0.6 1.2
tellraw @a[tag=lookout.sitter] [{"selector":"@s","color":"aqua"},{"text":" stands up.","color":"green"}]
