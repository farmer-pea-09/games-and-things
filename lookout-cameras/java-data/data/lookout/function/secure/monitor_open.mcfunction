tag @s add lookout.viewer
scoreboard players set #found lookout.var 0
data modify storage lookout:sec who set from entity @s UUID
execute as @e[type=minecraft:item_display,tag=lookout.display,distance=..80,sort=nearest] if score #found lookout.var matches 0 run function lookout:secure/monitor_one
execute if score #found lookout.var matches 0 run tellraw @s {"text":"No camera of yours is close enough.","color":"red"}
execute if score #found lookout.var matches 1 run function lookout:watch/begin
tag @s remove lookout.viewer
