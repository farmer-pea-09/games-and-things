execute if score @s lookout.seen matches 1 run setblock ~ ~ ~ minecraft:stone
execute if score @s lookout.seen matches 2 run setblock ~ ~ ~ minecraft:cobblestone
execute if score @s lookout.seen matches 3 run setblock ~ ~ ~ minecraft:oak_planks
execute if score @s lookout.seen matches 4 run setblock ~ ~ ~ minecraft:spruce_planks
execute if score @s lookout.seen matches 5 run setblock ~ ~ ~ minecraft:bookshelf
execute if score @s lookout.seen matches 6 run setblock ~ ~ ~ minecraft:bricks
execute if score @s lookout.seen matches 7 run setblock ~ ~ ~ minecraft:stone_bricks
execute if score @s lookout.seen matches 8 run setblock ~ ~ ~ minecraft:deepslate_bricks
execute if score @s lookout.seen matches 9 run setblock ~ ~ ~ minecraft:mossy_cobblestone
execute if score @s lookout.seen matches 10 run setblock ~ ~ ~ minecraft:iron_block
tag @s remove lookout.open
playsound minecraft:block.piston.contract block @a ~ ~ ~ 0.6 1.2
tellraw @a[tag=lookout.passer,limit=1] {"text":"Hidden door shut.","color":"green"}
