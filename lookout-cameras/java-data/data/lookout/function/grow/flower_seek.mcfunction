scoreboard players set #ate lookout.var 0
execute if entity @s[tag=lookout.fedflower] run return 0
execute if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute if block ~ ~ ~ minecraft:torchflower_crop run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~1 ~ ~ if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~-1 ~ ~ if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~ ~ ~1 if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~ ~ ~-1 if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~ ~-1 ~ if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~1 ~-1 ~ if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~-1 ~-1 ~ if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~ ~-1 ~1 if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~ ~-1 ~-1 if block ~ ~ ~ minecraft:torchflower run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~1 ~ ~ if block ~ ~ ~ minecraft:torchflower_crop run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~-1 ~ ~ if block ~ ~ ~ minecraft:torchflower_crop run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~ ~ ~1 if block ~ ~ ~ minecraft:torchflower_crop run function lookout:grow/eat_flower
execute if score #ate lookout.var matches 1 run return 0
execute positioned ~ ~ ~-1 if block ~ ~ ~ minecraft:torchflower_crop run function lookout:grow/eat_flower
