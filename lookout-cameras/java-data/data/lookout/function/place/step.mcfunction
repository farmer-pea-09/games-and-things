scoreboard players add #step lookout.var 1
execute if score #step lookout.var matches 25.. run return 0
execute unless block ~ ~ ~ #lookout:passable run function lookout:place/hit
execute if score #hit lookout.var matches 0 positioned ^ ^ ^0.25 run function lookout:place/step
