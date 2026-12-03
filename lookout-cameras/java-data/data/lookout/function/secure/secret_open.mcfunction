scoreboard players set @s lookout.seen 0
execute if block ~ ~ ~ minecraft:stone run scoreboard players set @s lookout.seen 1
execute if block ~ ~ ~ minecraft:cobblestone run scoreboard players set @s lookout.seen 2
execute if block ~ ~ ~ minecraft:oak_planks run scoreboard players set @s lookout.seen 3
execute if block ~ ~ ~ minecraft:spruce_planks run scoreboard players set @s lookout.seen 4
execute if block ~ ~ ~ minecraft:bookshelf run scoreboard players set @s lookout.seen 5
execute if block ~ ~ ~ minecraft:bricks run scoreboard players set @s lookout.seen 6
execute if block ~ ~ ~ minecraft:stone_bricks run scoreboard players set @s lookout.seen 7
execute if block ~ ~ ~ minecraft:deepslate_bricks run scoreboard players set @s lookout.seen 8
execute if block ~ ~ ~ minecraft:mossy_cobblestone run scoreboard players set @s lookout.seen 9
execute if block ~ ~ ~ minecraft:iron_block run scoreboard players set @s lookout.seen 10
execute if score @s lookout.seen matches ..0 run tellraw @a[tag=lookout.passer,limit=1] {"text":"That block cannot hide a door. Use stone, planks, a bookshelf, or bricks.","color":"red"}
execute if score @s lookout.seen matches 1.. run setblock ~ ~ ~ minecraft:air
execute if score @s lookout.seen matches 1.. run tag @s add lookout.open
execute if score @s lookout.seen matches 1.. run tellraw @a[tag=lookout.passer,limit=1] {"text":"Hidden door opened.","color":"green"}
execute if score @s lookout.seen matches 1.. run playsound minecraft:block.piston.extend block @a ~ ~ ~ 0.6 1.4
