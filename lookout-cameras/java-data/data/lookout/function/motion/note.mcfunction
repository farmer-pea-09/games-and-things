execute store success score #hasowner lookout.var run data get entity @e[type=minecraft:item_display,tag=lookout.this,limit=1] item.components."minecraft:custom_data".owner
data modify storage lookout:tmp uuid set from entity @s UUID
execute store success score #self lookout.var run data modify storage lookout:tmp uuid set from entity @e[type=minecraft:item_display,tag=lookout.this,limit=1] item.components."minecraft:custom_data".owner
execute if score #hasowner lookout.var matches 1 if score #self lookout.var matches 0 run return 0
execute store result score #now lookout.var run time query gametime
scoreboard players operation #gap lookout.var = #now lookout.var
scoreboard players operation #gap lookout.var -= @s lookout.seenat
execute if score @s lookout.seen = #cid lookout.var if score #gap lookout.var matches 0..600 run return 0
scoreboard players operation @s lookout.seen = #cid lookout.var
scoreboard players operation @s lookout.seenat = #now lookout.var
function lookout:friend/name
data modify storage lookout:motion cur.name set from storage lookout:friend name
execute store result storage lookout:motion cur.cam int 1 run scoreboard players get #cid lookout.var
data modify storage lookout:motion list append from storage lookout:motion cur
execute store result score #count lookout.var run data get storage lookout:motion list
execute if score #count lookout.var matches 13.. run data remove storage lookout:motion list[0]
