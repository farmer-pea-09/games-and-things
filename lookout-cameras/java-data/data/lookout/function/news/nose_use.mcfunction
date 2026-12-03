scoreboard players set #nosed lookout.var 0
execute if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} at @s if entity @e[type=minecraft:villager,tag=lookout.nonose,distance=..4] run function lookout:news/nose_put
execute if score #nosed lookout.var matches 1 run return 0
execute if items entity @s armor.head *[minecraft:custom_data~{lookout:{id:"nose"}}] run tellraw @s {"text":"You are already wearing a nose.","color":"gray"}
execute if items entity @s armor.head *[minecraft:custom_data~{lookout:{id:"nose"}}] run return 0
execute unless items entity @s armor.head * run item replace entity @s armor.head from entity @s weapon.mainhand
execute unless items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"nose"}}] run return 0
execute if items entity @s armor.head *[minecraft:custom_data~{lookout:{id:"nose"}}] run item replace entity @s weapon.mainhand with minecraft:air
execute if items entity @s armor.head *[minecraft:custom_data~{lookout:{id:"nose"}}] run tellraw @s {"text":"You put the nose on.","color":"gold"}
execute unless items entity @s armor.head *[minecraft:custom_data~{lookout:{id:"nose"}}] run tellraw @s {"text":"Take off your helmet, then use the nose again.","color":"gray"}
