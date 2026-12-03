summon minecraft:marker ~ ~ ~ {Tags:["lookout.home"]}
kill @e[type=minecraft:marker,tag=lookout.pending,distance=..1.5]
scoreboard players add @s lookout.homes 1
scoreboard players add @s lookout.rep 2
execute if score @s lookout.rep matches 9.. run scoreboard players set @s lookout.rep 8
execute if entity @s[tag=lookout.loved] run data modify storage lookout:news msg set value "The town loves the new house."
execute if entity @s[tag=lookout.loved] run data modify storage lookout:news color set value "gold"
execute if entity @s[tag=lookout.loved] run scoreboard players set #tone lookout.var 2
execute if entity @s[tag=lookout.loved] run function lookout:news/speak with storage lookout:news
execute if entity @s[tag=lookout.loved] run return 0
execute if score @s lookout.fed matches 1.. run function lookout:news/love
execute if entity @s[tag=lookout.loved] run return 0
data modify storage lookout:news msg set value "A new house! Bring bread and the town will love you."
data modify storage lookout:news color set value "green"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
