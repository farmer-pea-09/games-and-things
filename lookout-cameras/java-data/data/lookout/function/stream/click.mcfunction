execute on target run tag @s add lookout.rider
data remove entity @s interaction
execute unless entity @a[tag=lookout.rider,limit=1] run return 0
scoreboard players operation #id lookout.id = @s lookout.id
execute as @e[tag=lookout.ride] if score @s lookout.id = #id lookout.id run tag @s add lookout.thisride
execute as @e[type=minecraft:item_display,tag=lookout.rideshow] if score @s lookout.id = #id lookout.id run tag @s add lookout.thisshow
scoreboard players set #sneak lookout.var 0
execute as @a[tag=lookout.rider,limit=1] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run scoreboard players set #sneak lookout.var 1
execute if score #sneak lookout.var matches 1 run function lookout:stream/park
tag @e[tag=lookout.thisride] remove lookout.thisride
tag @e[tag=lookout.thisshow] remove lookout.thisshow
tag @a[tag=lookout.rider] remove lookout.rider
