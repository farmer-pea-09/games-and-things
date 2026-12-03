execute as @e[type=minecraft:interaction,tag=lookout.sechit] if data entity @s attack run function lookout:secure/break
execute as @e[type=minecraft:interaction,tag=lookout.sechit] if data entity @s interaction at @s run function lookout:secure/lock_click
execute as @e[type=minecraft:interaction,tag=lookout.sechit] if data entity @s interaction at @s run function lookout:secure/turret_click
execute as @e[type=minecraft:interaction,tag=lookout.monhit] if data entity @s interaction run function lookout:secure/monitor_use
execute as @e[tag=lookout.pulsing,scores={lookout.cool=..0}] at @s if block ~ ~ ~ minecraft:redstone_block run setblock ~ ~ ~ minecraft:air
execute as @e[tag=lookout.pulsing,scores={lookout.cool=..0}] run tag @s remove lookout.pulsing
execute as @e[scores={lookout.cool=1..}] run scoreboard players remove @s lookout.cool 1
execute as @e[type=minecraft:marker,tag=lookout.held,scores={lookout.cool=..0}] at @s run function lookout:secure/close_door
execute as @e[type=minecraft:item_display,tag=lookout.flying] at @s run function lookout:secure/drone_fly
scoreboard players add #beam lookout.var 1
execute if score #beam lookout.var matches 10.. run function lookout:secure/beam_scan
