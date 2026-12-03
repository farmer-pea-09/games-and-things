scoreboard players remove #step woodlend.var 1
execute if score #food woodlend.var matches 0 if block ~ ~ ~ #woodlend:food align xyz positioned ~0.5 ~0.5 ~0.5 run function woodlend:claim
execute if score #food woodlend.var matches 1 if block ~ ~ ~ #woodlend:potato_food align xyz positioned ~0.5 ~0.5 ~0.5 run function woodlend:claim
execute if score #food woodlend.var matches 2 if block ~ ~ ~ #woodlend:snow_food align xyz positioned ~0.5 ~0.5 ~0.5 run function woodlend:claim
execute if score #food woodlend.var matches 3 if block ~ ~ ~ #woodlend:elf_food align xyz positioned ~0.5 ~0.5 ~0.5 run function woodlend:claim
execute if score #claimed woodlend.var matches 1.. run return 0
execute if score #step woodlend.var matches 1.. if block ~ ~ ~ #minecraft:replaceable positioned ^ ^ ^0.2 run function woodlend:ray
execute if score #step woodlend.var matches 1.. unless block ~ ~ ~ #minecraft:replaceable run function woodlend:beside
