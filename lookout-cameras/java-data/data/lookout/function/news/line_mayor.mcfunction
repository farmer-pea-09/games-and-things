scoreboard players set #pool lookout.var 4
function lookout:news/pick
execute if entity @s[tag=lookout.loved] if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The town loves you. The grand house is your house too."
execute if entity @s[tag=lookout.loved] if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Come in. I kept the good chair for you."
execute if entity @s[tag=lookout.loved] if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Bread, a house, and a safe town. Well done."
execute if entity @s[tag=lookout.loved] if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Stay for supper. The town insists."
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches ..-2 if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Stay away from the grand house."
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches ..-2 if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "The town is watching you. So am I."
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches ..-2 if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "My door stays shut for you."
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches ..-2 if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Make amends before you knock."
execute if entity @s[tag=!lookout.loved] unless score @s lookout.rep matches ..-2 run function lookout:news/line_mayor_hi
execute if entity @s[tag=lookout.loved] run data modify storage lookout:news color set value "gold"
execute if score @s lookout.rep matches ..-2 run data modify storage lookout:news color set value "red"
execute if entity @s[tag=!lookout.loved] unless score @s lookout.rep matches ..-2 run data modify storage lookout:news color set value "gold"
execute if score @s lookout.rep matches ..-2 run scoreboard players set #tone lookout.var 1
execute unless score @s lookout.rep matches ..-2 run scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
