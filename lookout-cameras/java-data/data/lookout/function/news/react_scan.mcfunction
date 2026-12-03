execute unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run tag @s remove lookout.snktalk
execute unless items entity @s weapon.mainhand minecraft:egg run tag @s remove lookout.eggtalk
execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..2] run tag @s remove lookout.bumptalk
execute unless entity @e[type=minecraft:zombie,distance=..16] unless entity @e[type=minecraft:husk,distance=..16] unless entity @e[type=minecraft:drowned,distance=..16] unless entity @e[type=minecraft:zombie_villager,distance=..16] run tag @s remove lookout.zombietalk
execute as @e[type=minecraft:villager,tag=lookout.onfire,distance=..24] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_on_fire":true}}} run tag @s remove lookout.onfire
execute as @e[type=minecraft:villager,tag=lookout.saidwet,distance=..24] at @s unless block ~ ~ ~ minecraft:water unless predicate {"type":"minecraft:weather_check","raining":true} run tag @s remove lookout.saidwet
execute if function lookout:news/react_fire run return 0
execute if function lookout:news/react_wet run return 0
execute if function lookout:news/react_fall run return 0
execute if function lookout:news/react_zombie run return 0
execute if function lookout:news/react_blast run return 0
execute if function lookout:news/react_golem run return 0
execute if function lookout:news/react_fight run return 0
execute if function lookout:news/react_baby run return 0
execute if function lookout:news/react_egg run return 0
execute if function lookout:news/react_sneak run return 0
execute if function lookout:news/react_bump run return 0
execute if function lookout:news/react_bedjump run return 0
execute if function lookout:news/react_talk run return 0
execute if function lookout:news/react_bucket run return 0
