advancement revoke @s only lookout:react_breed
execute unless function lookout:news/react_ready run return 0
scoreboard players set #born lookout.var 0
execute as @e[type=minecraft:villager,tag=!lookout.guide,distance=..6] run function lookout:news/react_born_one
execute if score #born lookout.var matches 0 run return 0
data modify storage lookout:news msg set value "A new neighbor just stepped out of the egg."
data modify storage lookout:news color set value "aqua"
scoreboard players set #tone lookout.var 2
function lookout:news/react_blurt
