scoreboard players add #step lookout.var 1
execute if score #step lookout.var matches 28.. run return 0
execute as @e[type=#lookout:threat,tag=!lookout.tamed,distance=..1.15] run tag @s add lookout.target
execute if entity @e[tag=lookout.target,limit=1] run return 0
execute positioned ^ ^ ^0.5 run function lookout:secure/remote_step
