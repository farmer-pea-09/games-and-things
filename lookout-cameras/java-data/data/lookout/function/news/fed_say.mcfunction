playsound minecraft:entity.generic.eat neutral @a ~ ~ ~ 0.5 1
execute store result score #pick lookout.var run time query gametime
scoreboard players set #pool lookout.var 4
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if entity @s[tag=lookout.loved] if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The town loves you. Thank you for the bread."
execute if entity @s[tag=lookout.loved] if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Warm bread. You really do belong here."
execute if entity @s[tag=lookout.loved] if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "I will share this loaf with the square."
execute if entity @s[tag=lookout.loved] if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Another loaf? The town loves you for it."
execute if entity @s[tag=lookout.loved] run data modify storage lookout:news color set value "gold"
execute if entity @s[tag=lookout.loved] run scoreboard players set #tone lookout.var 2
execute if entity @s[tag=lookout.loved] run function lookout:news/speak with storage lookout:news
execute if entity @s[tag=lookout.loved] run return 0
execute if score @s lookout.homes matches 1.. run function lookout:news/love
execute if entity @s[tag=lookout.loved] run return 0
execute store result score #pick lookout.var run time query gametime
scoreboard players set #pool lookout.var 3
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Thank you for the bread. Build a house and the town will love you."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "This loaf is wonderful. A new house would finish the gift."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Bread for the town. Now raise a house beside us."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
