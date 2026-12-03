advancement revoke @s only lookout:sit_child
execute if items entity @s weapon.mainhand minecraft:name_tag run return 0
execute if items entity @s weapon.mainhand minecraft:shears run return 0
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"cuffs"}}] run return 0
execute unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run return 0
tag @s add lookout.sitter
execute at @s as @n[type=minecraft:villager,tag=!lookout.guide,distance=..6] if entity @s[tag=lookout.child] run function lookout:news/child_toggle
tag @s remove lookout.sitter
