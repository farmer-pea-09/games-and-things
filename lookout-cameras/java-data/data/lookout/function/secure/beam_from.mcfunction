tag @s add lookout.beamself
scoreboard players operation #link lookout.id = @s lookout.cam
scoreboard players operation #self lookout.id = @s lookout.id
execute as @e[type=minecraft:item_display,tag=lookout.beam] if score @s lookout.cam = #link lookout.id unless score @s lookout.id = #self lookout.id run tag @s add lookout.partner
execute if entity @e[tag=lookout.partner,limit=1] facing entity @e[tag=lookout.partner,limit=1] feet positioned ^ ^ ^0.6 run function lookout:secure/beam_walk
tag @e[tag=lookout.partner] remove lookout.partner
tag @s remove lookout.beamself
