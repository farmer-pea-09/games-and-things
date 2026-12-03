function lookout:secure/same_owner
execute unless score #diff lookout.var matches 0 run return 0
scoreboard players set #found lookout.var 1
scoreboard players add #pair lookout.id 1
scoreboard players operation @s lookout.cam = #pair lookout.id
scoreboard players operation @e[tag=lookout.new] lookout.cam = #pair lookout.id
tag @s add lookout.beamsrc
tag @s remove lookout.unlinked
tellraw @a[tag=lookout.placer,limit=1] {"text":"Beam linked. You can walk through your own beam.","color":"green"}
