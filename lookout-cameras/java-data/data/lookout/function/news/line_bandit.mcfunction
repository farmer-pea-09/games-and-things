scoreboard players set #pool lookout.var 8
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The emeralds were sitting in the bank."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Catch me. I dare you."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "These green stones are mine."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "A cell will not make me honest."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "I am still a bandit."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "Let me out and I will run again."
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "The vault was full. I only took a handful."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "Keep me here if you want a villager."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
execute at @n[type=minecraft:villager,tag=lookout.bandit,distance=..16] run playsound minecraft:entity.villager.no neutral @a ~ ~ ~ 1 1.2
function lookout:news/speak with storage lookout:news
