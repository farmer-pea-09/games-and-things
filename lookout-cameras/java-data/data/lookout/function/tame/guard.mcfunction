data merge entity @s {NoAI:1b,PersistenceRequired:1b}
execute unless entity @e[tag=lookout.foe,distance=..2.4] run function lookout:tame/chasefoe
execute if entity @e[tag=lookout.foe,distance=..3.2] unless score @s lookout.cool matches 1.. run function lookout:tame/bite
tag @a[tag=lookout.herder] remove lookout.herder
