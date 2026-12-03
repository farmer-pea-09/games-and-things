scoreboard players set #pool lookout.var 6
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The children are safe in the orphanage."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "I am the caretaker here."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "A child here would love a home."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "We have beds, bread, and patience."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "They play until someone chooses them."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "If you can raise a child, talk to me."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 0
function lookout:news/speak with storage lookout:news
execute if score @s lookout.kid matches 1.. run tellraw @s {"text":"Your child is still with you.","color":"gray"}
execute unless score @s lookout.kid matches 1.. if entity @e[type=minecraft:villager,tag=lookout.ward,distance=..16] run tellraw @s {"text":"[ Adopt a child ]","color":"green","click_event":{"action":"run_command","command":"/trigger lookout.adopt"}}
execute unless score @s lookout.kid matches 1.. unless entity @e[type=minecraft:villager,tag=lookout.ward,distance=..16] run tellraw @s {"text":"Every child here has a home already.","color":"gray"}
