execute if score #step lookout.var matches 10.. run return 0
execute if score #beddone lookout.var matches 1.. run return 0
execute if block ~ ~ ~ #minecraft:beds run function lookout:news/bed_at
scoreboard players add #step lookout.var 1
execute positioned ^ ^ ^0.5 run function lookout:news/bed_step
