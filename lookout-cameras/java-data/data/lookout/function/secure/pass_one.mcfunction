function lookout:secure/same_owner
execute unless score #diff lookout.var matches 0 run return 0
scoreboard players set #found lookout.var 1
tag @s add lookout.secsel
execute as @a[tag=lookout.passer,limit=1] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run function lookout:secure/secret_go
execute as @a[tag=lookout.passer,limit=1] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run function lookout:secure/open_lock
