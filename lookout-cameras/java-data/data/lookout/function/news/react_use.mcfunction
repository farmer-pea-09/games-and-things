advancement revoke @s only lookout:react_use
execute unless function lookout:news/react_ready run return 0
scoreboard players set #use lookout.var 0
execute if score #use lookout.var matches 0 anchored eyes positioned ^ ^ ^1 if block ~ ~ ~ minecraft:lever run scoreboard players set #use lookout.var 1
execute if score #use lookout.var matches 0 anchored eyes positioned ^ ^ ^2 if block ~ ~ ~ minecraft:lever run scoreboard players set #use lookout.var 1
execute if score #use lookout.var matches 0 anchored eyes positioned ^ ^ ^1 if block ~ ~ ~ #minecraft:doors run scoreboard players set #use lookout.var 2
execute if score #use lookout.var matches 0 anchored eyes positioned ^ ^ ^2 if block ~ ~ ~ #minecraft:doors run scoreboard players set #use lookout.var 2
execute if score #use lookout.var matches 0 anchored eyes positioned ^ ^ ^1 if block ~ ~ ~ #minecraft:beds run scoreboard players set #use lookout.var 3
execute if score #use lookout.var matches 0 anchored eyes positioned ^ ^ ^2 if block ~ ~ ~ #minecraft:beds run scoreboard players set #use lookout.var 3
execute if score #use lookout.var matches 0 run return 0
execute if score #use lookout.var matches 1 run data modify storage lookout:news msg set value "May I try that lever later?"
execute if score #use lookout.var matches 2 run data modify storage lookout:news msg set value "I like the sound of that door."
execute if score #use lookout.var matches 3 run data modify storage lookout:news msg set value "The coins under the blanket are not yours."
execute if score #use lookout.var matches 1..2 run data modify storage lookout:news color set value "yellow"
execute if score #use lookout.var matches 3 run data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 0
execute if score #use lookout.var matches 3 run scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
