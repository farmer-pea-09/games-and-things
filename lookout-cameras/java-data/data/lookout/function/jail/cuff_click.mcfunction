advancement revoke @s only lookout:cuff_villager
execute unless items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"cuffs"}}] run return 0
execute unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run return 0
execute if score @s lookout.cuff matches 1.. run tellraw @s {"text":"Walk the villager you already have to the cell first.","color":"gray"}
execute if score @s lookout.cuff matches 1.. run return 0
tag @s add lookout.officer
scoreboard players set #cuffed lookout.var 0
execute at @s as @n[type=minecraft:villager,tag=!lookout.guide,distance=..6] run function lookout:jail/cuff_try
execute if score #cuffed lookout.var matches 0 run tellraw @s {"text":"That villager cannot be arrested.","color":"gray"}
tag @s remove lookout.officer
