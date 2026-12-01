execute if score #type lookout.var matches 1 run function lookout:give/dome
execute if score #type lookout.var matches 2 run function lookout:give/night
execute if score #type lookout.var matches 3 run function lookout:give/spy
tellraw @s {"text":"Camera removed.","color":"gold"}
