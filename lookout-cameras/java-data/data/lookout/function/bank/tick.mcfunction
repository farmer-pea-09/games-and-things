execute unless entity @e[type=minecraft:marker,tag=lookout.bank] if entity @e[type=minecraft:marker,tag=lookout.cell] as @e[type=minecraft:marker,tag=lookout.cell,limit=1] at @s run function lookout:bank/seek
function lookout:bank/due
execute as @e[type=minecraft:villager,tag=lookout.bandit] run effect give @s minecraft:invisibility infinite 0 true
execute as @e[type=minecraft:villager,tag=lookout.bandit] at @s run function lookout:bank/step
execute as @e[type=minecraft:villager,tag=lookout.bandit,tag=lookout.inmate] at @s run function lookout:bank/sentence
execute as @e[type=minecraft:item_display,tag=lookout.banditshow] at @s run function lookout:bank/show
