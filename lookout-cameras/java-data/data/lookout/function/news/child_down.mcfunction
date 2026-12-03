tag @s add lookout.sit
data merge entity @s {NoAI:1b}
scoreboard players operation #id lookout.kid = @s lookout.kid
function lookout:news/child_free
particle minecraft:poof ~ ~0.3 ~ 0.15 0.1 0.15 0 8
playsound minecraft:entity.villager.no neutral @a[tag=lookout.sitter] ~ ~ ~ 0.6 0.8
tellraw @a[tag=lookout.sitter] [{"selector":"@s","color":"aqua"},{"text":" sits down and stays here.","color":"green"}]
