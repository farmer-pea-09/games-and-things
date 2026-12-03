advancement revoke @s only lookout:shear_nose
execute unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run return 0
execute unless items entity @s weapon.mainhand minecraft:shears run return 0
tag @s add lookout.snipper
scoreboard players set #nosed lookout.var 0
execute at @s as @n[type=minecraft:villager,tag=!lookout.guide,distance=..5] at @s run function lookout:news/nose_snip
tag @s remove lookout.snipper
