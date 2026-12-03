data modify storage lookout:sec block set value "minecraft:iron_door"
data modify storage lookout:sec facing set value "north"
data modify storage lookout:sec hinge set value "left"
scoreboard players set #kind lookout.var 1
scoreboard players set #face lookout.var 0
scoreboard players set #hinge lookout.var 0
execute if block ~ ~ ~ minecraft:oak_door run scoreboard players set #kind lookout.var 2
execute if block ~ ~ ~ minecraft:spruce_door run scoreboard players set #kind lookout.var 3
execute if block ~ ~ ~ minecraft:birch_door run scoreboard players set #kind lookout.var 4
execute if block ~ ~ ~ minecraft:jungle_door run scoreboard players set #kind lookout.var 5
execute if block ~ ~ ~ minecraft:acacia_door run scoreboard players set #kind lookout.var 6
execute if block ~ ~ ~ minecraft:dark_oak_door run scoreboard players set #kind lookout.var 7
execute if block ~ ~ ~ minecraft:mangrove_door run scoreboard players set #kind lookout.var 8
execute if block ~ ~ ~ minecraft:cherry_door run scoreboard players set #kind lookout.var 9
execute if block ~ ~ ~ minecraft:bamboo_door run scoreboard players set #kind lookout.var 10
execute if block ~ ~ ~ minecraft:crimson_door run scoreboard players set #kind lookout.var 11
execute if block ~ ~ ~ minecraft:warped_door run scoreboard players set #kind lookout.var 12
execute if block ~ ~ ~ minecraft:pale_oak_door run scoreboard players set #kind lookout.var 13
execute if block ~ ~ ~ minecraft:poplar_door run scoreboard players set #kind lookout.var 14
execute if block ~ ~ ~ minecraft:copper_door run scoreboard players set #kind lookout.var 15
execute if block ~ ~ ~ minecraft:exposed_copper_door run scoreboard players set #kind lookout.var 16
execute if block ~ ~ ~ minecraft:weathered_copper_door run scoreboard players set #kind lookout.var 17
execute if block ~ ~ ~ minecraft:oxidized_copper_door run scoreboard players set #kind lookout.var 18
execute if block ~ ~ ~ minecraft:waxed_copper_door run scoreboard players set #kind lookout.var 19
execute if block ~ ~ ~ minecraft:waxed_exposed_copper_door run scoreboard players set #kind lookout.var 20
execute if block ~ ~ ~ minecraft:waxed_weathered_copper_door run scoreboard players set #kind lookout.var 21
execute if block ~ ~ ~ minecraft:waxed_oxidized_copper_door run scoreboard players set #kind lookout.var 22
execute if score #kind lookout.var matches 2 run data modify storage lookout:sec block set value "minecraft:oak_door"
execute if score #kind lookout.var matches 3 run data modify storage lookout:sec block set value "minecraft:spruce_door"
execute if score #kind lookout.var matches 4 run data modify storage lookout:sec block set value "minecraft:birch_door"
execute if score #kind lookout.var matches 5 run data modify storage lookout:sec block set value "minecraft:jungle_door"
execute if score #kind lookout.var matches 6 run data modify storage lookout:sec block set value "minecraft:acacia_door"
execute if score #kind lookout.var matches 7 run data modify storage lookout:sec block set value "minecraft:dark_oak_door"
execute if score #kind lookout.var matches 8 run data modify storage lookout:sec block set value "minecraft:mangrove_door"
execute if score #kind lookout.var matches 9 run data modify storage lookout:sec block set value "minecraft:cherry_door"
execute if score #kind lookout.var matches 10 run data modify storage lookout:sec block set value "minecraft:bamboo_door"
execute if score #kind lookout.var matches 11 run data modify storage lookout:sec block set value "minecraft:crimson_door"
execute if score #kind lookout.var matches 12 run data modify storage lookout:sec block set value "minecraft:warped_door"
execute if score #kind lookout.var matches 13 run data modify storage lookout:sec block set value "minecraft:pale_oak_door"
execute if score #kind lookout.var matches 14 run data modify storage lookout:sec block set value "minecraft:poplar_door"
execute if score #kind lookout.var matches 15 run data modify storage lookout:sec block set value "minecraft:copper_door"
execute if score #kind lookout.var matches 16 run data modify storage lookout:sec block set value "minecraft:exposed_copper_door"
execute if score #kind lookout.var matches 17 run data modify storage lookout:sec block set value "minecraft:weathered_copper_door"
execute if score #kind lookout.var matches 18 run data modify storage lookout:sec block set value "minecraft:oxidized_copper_door"
execute if score #kind lookout.var matches 19 run data modify storage lookout:sec block set value "minecraft:waxed_copper_door"
execute if score #kind lookout.var matches 20 run data modify storage lookout:sec block set value "minecraft:waxed_exposed_copper_door"
execute if score #kind lookout.var matches 21 run data modify storage lookout:sec block set value "minecraft:waxed_weathered_copper_door"
execute if score #kind lookout.var matches 22 run data modify storage lookout:sec block set value "minecraft:waxed_oxidized_copper_door"
execute if block ~ ~ ~ #minecraft:doors[facing=south] run data modify storage lookout:sec facing set value "south"
execute if block ~ ~ ~ #minecraft:doors[facing=south] run scoreboard players set #face lookout.var 1
execute if block ~ ~ ~ #minecraft:doors[facing=west] run data modify storage lookout:sec facing set value "west"
execute if block ~ ~ ~ #minecraft:doors[facing=west] run scoreboard players set #face lookout.var 2
execute if block ~ ~ ~ #minecraft:doors[facing=east] run data modify storage lookout:sec facing set value "east"
execute if block ~ ~ ~ #minecraft:doors[facing=east] run scoreboard players set #face lookout.var 3
execute if block ~ ~ ~ #minecraft:doors[hinge=right] run data modify storage lookout:sec hinge set value "right"
execute if block ~ ~ ~ #minecraft:doors[hinge=right] run scoreboard players set #hinge lookout.var 1
function lookout:secure/set_open with storage lookout:sec
summon minecraft:marker ~ ~ ~ {Tags:["lookout.held","lookout.fresh"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.fresh] lookout.cool 80
scoreboard players operation @n[type=minecraft:marker,tag=lookout.fresh] lookout.type = #kind lookout.var
scoreboard players operation @n[type=minecraft:marker,tag=lookout.fresh] lookout.yaw = #face lookout.var
scoreboard players operation @n[type=minecraft:marker,tag=lookout.fresh] lookout.seen = #hinge lookout.var
tag @n[type=minecraft:marker,tag=lookout.fresh] remove lookout.fresh
scoreboard players add #opened lookout.var 1
