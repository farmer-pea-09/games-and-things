tag @s add lookout.loved
scoreboard players set @s lookout.rep 8
data modify storage lookout:news msg set value "The town loves you."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
execute at @n[type=minecraft:villager,tag=!lookout.guide,distance=..24] run particle minecraft:happy_villager ~ ~1 ~ 0.4 0.5 0.4 0 16
