execute if score @s lookout.cool matches 1.. run return 0
scoreboard players set @s lookout.cool 80
playsound minecraft:block.note_block.pling block @a ~ ~ ~ 1 0.5
playsound minecraft:block.bell.use block @a ~ ~ ~ 0.8 1.6
data modify storage lookout:sec who set from entity @s item.components."minecraft:custom_data".owner
execute as @a run function lookout:secure/alarm_who
execute as @e[type=minecraft:item_display,tag=lookout.signal] run function lookout:secure/signal_try
execute as @e[type=minecraft:item_display,tag=lookout.sentry] run function lookout:secure/sentry_try
execute as @e[type=minecraft:item_display,tag=lookout.drone] run function lookout:secure/drone_try
