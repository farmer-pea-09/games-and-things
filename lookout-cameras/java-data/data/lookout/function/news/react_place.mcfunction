advancement revoke @s only lookout:react_place
execute unless function lookout:news/react_ready run return 0
scoreboard players set #bed lookout.var 0
execute if dimension minecraft:the_nether anchored eyes positioned ^ ^ ^1 if block ~ ~ ~ #minecraft:beds run scoreboard players set #bed lookout.var 1
execute if dimension minecraft:the_nether anchored eyes positioned ^ ^ ^2 if block ~ ~ ~ #minecraft:beds run scoreboard players set #bed lookout.var 1
execute if dimension minecraft:the_nether anchored eyes positioned ^ ^ ^1 if block ~ ~-1 ~ #minecraft:beds run scoreboard players set #bed lookout.var 1
execute if score #bed lookout.var matches 1 run data modify storage lookout:news msg set value "A bed in this hot place will not end well."
execute if score #bed lookout.var matches 1 run data modify storage lookout:news color set value "red"
execute if score #bed lookout.var matches 1 run scoreboard players set #tone lookout.var 1
execute if score #bed lookout.var matches 0 run data modify storage lookout:news msg set value "Set that down gently. It could tip."
execute if score #bed lookout.var matches 0 run data modify storage lookout:news color set value "gold"
execute if score #bed lookout.var matches 0 run scoreboard players set #tone lookout.var 0
function lookout:news/react_blurt
