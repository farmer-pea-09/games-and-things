advancement revoke @s only lookout:react_crop
execute unless function lookout:news/react_ready run return 0
data modify storage lookout:news msg set value "Step off the soil. The shoots are still young."
data modify storage lookout:news color set value "green"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
