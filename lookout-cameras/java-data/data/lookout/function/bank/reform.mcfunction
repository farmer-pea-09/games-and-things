tag @s remove lookout.arrested
tag @s remove lookout.loot
tag @s remove lookout.bandit
tag @s add lookout.reformed
tag @s add lookout.dated
kill @e[type=minecraft:item_display,tag=lookout.banditshow]
effect clear @s minecraft:invisibility
data remove entity @s active_effects
data remove entity @s CustomName
data merge entity @s {NoAI:0b,Invulnerable:1b,PersistenceRequired:1b,CustomNameVisible:0b,VillagerData:{type:"minecraft:plains",profession:"minecraft:none",level:1}}
execute store result score @s lookout.term run time query day
function lookout:bank/restore
playsound minecraft:entity.villager.yes neutral @a ~ ~ ~ 1 1.1
data modify storage lookout:news msg set value "I am a villager again. Please let me out."
data modify storage lookout:news color set value "green"
tag @s add lookout.talker
function lookout:news/speak with storage lookout:news
tag @s remove lookout.talker
tellraw @a[distance=..24] {"text":"He is a normal villager now. He stays in the cell until you press Release. Another bandit comes in three days.","color":"green"}
