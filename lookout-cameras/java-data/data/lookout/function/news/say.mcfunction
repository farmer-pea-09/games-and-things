scoreboard players add @s lookout.chat 1
scoreboard players operation #line lookout.var = @s lookout.chat
execute if score #ctx lookout.var matches 12 run function lookout:news/line_bandit
execute if score #ctx lookout.var matches 12 run return 0
execute if score #ctx lookout.var matches 10 run function lookout:news/line_inmate
execute if score #ctx lookout.var matches 10 run return 0
execute if score #ctx lookout.var matches 11 run function lookout:news/line_freed
execute if score #ctx lookout.var matches 11 run return 0
execute if score #ctx lookout.var matches 2 run function lookout:news/line_threat
execute if score #ctx lookout.var matches 2 run return 0
execute if score #ctx lookout.var matches 1 run function lookout:news/line_gadget
execute if score #ctx lookout.var matches 1 run return 0
execute if score #ctx lookout.var matches 3 run function lookout:news/line_wary
execute if score #ctx lookout.var matches 3 run return 0
execute if score #ctx lookout.var matches 4 run function lookout:news/line_glad
execute if score #ctx lookout.var matches 4 run return 0
execute if score #ctx lookout.var matches 5 run function lookout:news/line_love
execute if score #ctx lookout.var matches 5 run return 0
execute if score #ctx lookout.var matches 6 run function lookout:news/line_mayor
execute if score #ctx lookout.var matches 6 run return 0
execute if score #ctx lookout.var matches 7 run function lookout:news/line_noseon
execute if score #ctx lookout.var matches 7 run return 0
execute if score #ctx lookout.var matches 8 run function lookout:news/line_noseoff
execute if score #ctx lookout.var matches 8 run return 0
execute if score #ctx lookout.var matches 9 run function lookout:news/line_keeper
execute if score #ctx lookout.var matches 9 run return 0
execute if score #ctx lookout.var matches 13 run function lookout:news/line_chef
execute if score #ctx lookout.var matches 13 run return 0
execute if score #ctx lookout.var matches 14 run function lookout:news/line_diner
execute if score #ctx lookout.var matches 14 run return 0
execute if score #ctx lookout.var matches 15 run function lookout:news/line_shop
execute if score #ctx lookout.var matches 15 run return 0
function lookout:news/line_chat
