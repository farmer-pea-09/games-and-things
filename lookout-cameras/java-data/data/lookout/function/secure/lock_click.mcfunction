scoreboard players operation #id lookout.id = @s lookout.id
scoreboard players set #shot lookout.var 0
execute as @e[type=minecraft:item_display,tag=lookout.lock] if score @s lookout.id = #id lookout.id run scoreboard players set #shot lookout.var 1
execute unless score #shot lookout.var matches 1 run return 0
data remove entity @s interaction
execute at @s run tag @p[distance=..8] add lookout.passer
execute as @e[type=minecraft:item_display,tag=lookout.lock] if score @s lookout.id = #id lookout.id at @s run function lookout:secure/lock_open
tag @a[tag=lookout.passer] remove lookout.passer
