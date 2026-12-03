particle minecraft:electric_spark ~ ~1 ~ 0 0 0 0 1 force
execute positioned ~ ~1 ~ as @e[distance=..1.2] run function lookout:secure/beam_touch
scoreboard players add #walk lookout.var 1
execute if score #walk lookout.var matches 32.. run return 0
execute if entity @e[tag=lookout.partner,distance=..0.9] run return 0
execute positioned ^ ^ ^0.5 run function lookout:secure/beam_step
