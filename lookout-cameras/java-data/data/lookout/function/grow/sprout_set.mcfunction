execute if score @s lookout.type matches 1 run setblock ~ ~-1 ~ minecraft:farmland[moisture=7]
execute if score @s lookout.type matches 1 if score @s lookout.grow matches 0 run setblock ~ ~ ~ minecraft:wheat[age=0]
execute if score @s lookout.type matches 1 if score @s lookout.grow matches 1 run setblock ~ ~ ~ minecraft:wheat[age=3]
execute if score @s lookout.type matches 1 if score @s lookout.grow matches 2 run setblock ~ ~ ~ minecraft:wheat[age=7]
execute if score @s lookout.type matches 2 run setblock ~ ~-1 ~ minecraft:farmland[moisture=7]
execute if score @s lookout.type matches 2 if score @s lookout.grow matches 0 run setblock ~ ~ ~ minecraft:carrots[age=1]
execute if score @s lookout.type matches 2 if score @s lookout.grow matches 1 run setblock ~ ~ ~ minecraft:carrots[age=4]
execute if score @s lookout.type matches 2 if score @s lookout.grow matches 2 run setblock ~ ~ ~ minecraft:carrots[age=7]
execute if score @s lookout.type matches 3 run setblock ~ ~-1 ~ minecraft:farmland[moisture=7]
execute if score @s lookout.type matches 3 if score @s lookout.grow matches 0 run setblock ~ ~ ~ minecraft:beetroots[age=0]
execute if score @s lookout.type matches 3 if score @s lookout.grow matches 1 run setblock ~ ~ ~ minecraft:beetroots[age=1]
execute if score @s lookout.type matches 3 if score @s lookout.grow matches 2 run setblock ~ ~ ~ minecraft:beetroots[age=3]
execute if score @s lookout.type matches 4 run setblock ~ ~-1 ~ minecraft:farmland[moisture=7]
execute if score @s lookout.type matches 4 if score @s lookout.grow matches 0 run setblock ~ ~ ~ minecraft:potatoes[age=0]
execute if score @s lookout.type matches 4 if score @s lookout.grow matches 1 run setblock ~ ~ ~ minecraft:potatoes[age=3]
execute if score @s lookout.type matches 4 if score @s lookout.grow matches 2 run setblock ~ ~ ~ minecraft:potatoes[age=7]
execute if score @s lookout.type matches 5 run setblock ~ ~-1 ~ minecraft:grass_block
execute if score @s lookout.type matches 5 if score @s lookout.grow matches 0 run setblock ~ ~ ~ minecraft:sweet_berry_bush[age=0]
execute if score @s lookout.type matches 5 if score @s lookout.grow matches 1 run setblock ~ ~ ~ minecraft:sweet_berry_bush[age=1]
execute if score @s lookout.type matches 5 if score @s lookout.grow matches 2 run setblock ~ ~ ~ minecraft:sweet_berry_bush[age=3]
execute if score @s lookout.type matches 6 run setblock ~ ~-1 ~ minecraft:farmland[moisture=7]
execute if score @s lookout.type matches 6 if score @s lookout.grow matches 0 run setblock ~ ~ ~ minecraft:wheat[age=0]
execute if score @s lookout.type matches 6 if score @s lookout.grow matches 1 run setblock ~ ~ ~ minecraft:wheat[age=3]
execute if score @s lookout.type matches 6 if score @s lookout.grow matches 2 run setblock ~ ~ ~ minecraft:wheat[age=7]
execute if score @s lookout.type matches 7 run setblock ~ ~-1 ~ minecraft:grass_block
execute if score @s lookout.type matches 7 if score @s lookout.grow matches 0 run setblock ~ ~ ~ minecraft:dandelion
execute if score @s lookout.type matches 7 if score @s lookout.grow matches 0 if block ~ ~1 ~ minecraft:sunflower run setblock ~ ~1 ~ minecraft:air strict
execute if score @s lookout.type matches 7 if score @s lookout.grow matches 1.. run setblock ~ ~1 ~ minecraft:sunflower[half=upper] strict
execute if score @s lookout.type matches 7 if score @s lookout.grow matches 1.. run setblock ~ ~ ~ minecraft:sunflower[half=lower] strict
execute if score @s lookout.type matches 8 run setblock ~ ~-1 ~ minecraft:grass_block
execute if score @s lookout.type matches 8 if score @s lookout.grow matches 0 run setblock ~ ~ ~ minecraft:fern
execute if score @s lookout.type matches 8 if score @s lookout.grow matches 1.. run setblock ~ ~ ~ minecraft:creeper_head
