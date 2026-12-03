advancement revoke @s only lookout:react_summon
execute unless function lookout:news/react_ready run return 0
data modify storage lookout:news msg set value "A new neighbor just stepped out of the egg."
data modify storage lookout:news color set value "aqua"
scoreboard players set #tone lookout.var 2
function lookout:news/react_blurt
