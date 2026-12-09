execute if entity @e[type=minecraft:marker,tag=lookout.delivery] run tellraw @a[distance=..8] {"text":"You already have a hot order. Deliver that slice first.","color":"gray"}
execute if entity @e[type=minecraft:marker,tag=lookout.delivery] run return 0
scoreboard players set @s lookout.cool 40
execute store result score #kind lookout.var run random value 0..3
function lookout:oven/place
execute if score #spot lookout.var matches 0 run tellraw @a[distance=..8] {"text":"Every neighbor is out. Press the button again in a moment.","color":"gray"}
execute if score #spot lookout.var matches 0 run return 0
scoreboard players operation @n[type=minecraft:marker,tag=lookout.delivery] lookout.type = #kind lookout.var
execute if score #kind lookout.var matches 0 run tellraw @a {"text":"Order up: a cheese slice. Cook wheat and a milk bucket in the oven. The neighbor is outside the front door.","color":"gold"}
execute if score #kind lookout.var matches 1 run tellraw @a {"text":"Order up: a mushroom slice. Cook wheat and a brown mushroom in the oven. The neighbor is outside the front door.","color":"gold"}
execute if score #kind lookout.var matches 2 run tellraw @a {"text":"Order up: a garden slice. Cook wheat and a beetroot in the oven. The neighbor is outside the front door.","color":"gold"}
execute if score #kind lookout.var matches 3 run tellraw @a {"text":"Order up: a berry slice. Cook wheat and sweet berries in the oven. The neighbor is outside the front door.","color":"gold"}
playsound minecraft:block.bell.use block @a ~ ~ ~ 1 1.2
