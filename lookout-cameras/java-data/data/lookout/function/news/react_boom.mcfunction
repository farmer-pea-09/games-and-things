advancement revoke @s only lookout:react_boom
execute unless function lookout:news/react_ready run return 0
data modify storage lookout:news msg set value "The blast threw the blocks around."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
