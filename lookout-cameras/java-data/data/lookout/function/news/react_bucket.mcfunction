execute unless score @s lookout.bkt > @s lookout.bktw run return 0
execute unless items entity @s weapon.mainhand minecraft:bucket run return 0
data modify storage lookout:news msg set value "Your bucket will stay empty. There is no water there."
data modify storage lookout:news color set value "aqua"
scoreboard players set #tone lookout.var 0
function lookout:news/react_blurt
return 1
