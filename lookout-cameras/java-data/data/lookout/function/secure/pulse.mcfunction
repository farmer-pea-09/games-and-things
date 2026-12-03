execute unless block ~ ~ ~ minecraft:air run tellraw @a[tag=lookout.passer,limit=1] {"text":"That spot is not empty, so it cannot power a door.","color":"red"}
execute if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:redstone_block
execute if block ~ ~ ~ minecraft:redstone_block run scoreboard players set @s lookout.cool 50
execute if block ~ ~ ~ minecraft:redstone_block run tag @s add lookout.pulsing
