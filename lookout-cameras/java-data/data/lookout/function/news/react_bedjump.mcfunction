execute unless score @s lookout.jmp > @s lookout.jmpw run return 0
execute unless block ~ ~ ~ #minecraft:beds unless block ~ ~-1 ~ #minecraft:beds run return 0
data modify storage lookout:news msg set value "The coins under the blanket are not yours."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
return 1
