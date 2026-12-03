execute unless score @s lookout.tlk > @s lookout.tlkw run return 0
scoreboard players set #em lookout.var 0
execute if items entity @s container.* minecraft:emerald run scoreboard players set #em lookout.var 1
execute if items entity @s weapon.offhand minecraft:emerald run scoreboard players set #em lookout.var 1
scoreboard players add @s lookout.chat 1
scoreboard players operation #pick lookout.var = @s lookout.chat
scoreboard players set #pool lookout.var 2
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #em lookout.var matches 1 if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "I can trade, if those emeralds are for the counter."
execute if score #em lookout.var matches 1 if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "The counter is open."
execute if score #em lookout.var matches 0 run data modify storage lookout:news msg set value "Even one emerald would help the stall."
data modify storage lookout:news color set value "green"
scoreboard players set #tone lookout.var 2
function lookout:news/react_blurt
return 1
