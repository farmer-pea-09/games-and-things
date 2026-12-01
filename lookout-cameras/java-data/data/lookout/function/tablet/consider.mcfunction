function lookout:tablet/check_access
execute if score #ok lookout.var matches 0 run return 0
scoreboard players operation #start lookout.var = @s lookout.page
scoreboard players operation #start lookout.var *= #8 lookout.var
scoreboard players operation #end lookout.var = #start lookout.var
scoreboard players add #end lookout.var 8
execute if score #match lookout.var >= #start lookout.var if score #match lookout.var < #end lookout.var run function lookout:tablet/print
scoreboard players add #match lookout.var 1
