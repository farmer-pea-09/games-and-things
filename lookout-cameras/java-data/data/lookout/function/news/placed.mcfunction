execute if data entity @s SleepingPos run return 0
scoreboard players set #beddone lookout.var 0
scoreboard players set #step lookout.var 0
execute anchored eyes positioned ^ ^ ^0.5 run function lookout:news/bed_step
