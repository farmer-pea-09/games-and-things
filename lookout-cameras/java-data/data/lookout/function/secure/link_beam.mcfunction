data modify storage lookout:sec who set from entity @s UUID
scoreboard players set #found lookout.var 0
execute at @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] as @e[type=minecraft:item_display,tag=lookout.beam,tag=lookout.unlinked,tag=!lookout.new,distance=..16] if score #found lookout.var matches 0 run function lookout:secure/link_one
execute if score #found lookout.var matches 0 run tag @e[type=minecraft:item_display,tag=lookout.new] add lookout.unlinked
