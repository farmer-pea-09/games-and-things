tag @s add lookout.placer
scoreboard players set #step lookout.var 0
scoreboard players set #hit lookout.var 0
execute at @s anchored eyes positioned ^ ^ ^ run function lookout:stream/step
execute if score #hit lookout.var matches 0 run tellraw @s {"text":"Look at a block within 6 blocks.","color":"red"}
tag @s remove lookout.placer
