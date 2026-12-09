tag @s remove lookout.reformed
tag @s remove lookout.dated
tag @s remove lookout.loot
tag @s add lookout.bandit
data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,CustomNameVisible:1b,CustomName:{text:"Bandit",color:"red"},VillagerData:{type:"minecraft:plains",profession:"minecraft:nitwit",level:1}}
execute if entity @s[tag=lookout.inmate] run scoreboard players set @s lookout.term 1200
execute unless entity @e[type=minecraft:item_display,tag=lookout.banditshow] at @s run summon minecraft:item_display ~ ~ ~ {Tags:["lookout.banditshow"],teleport_duration:2,billboard:"fixed",item_display:"fixed",view_range:1f,brightness:{sky:15,block:15},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"lookout:bandit"}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
effect give @s minecraft:invisibility infinite 0 true
execute if entity @s[tag=lookout.inmate] run tellraw @a {"text":"The villager is a bandit again. He is still in the cell.","color":"red"}
execute if entity @s[tag=!lookout.inmate] run tellraw @a {"text":"The villager is a bandit again. He is going for the bank.","color":"red"}
playsound minecraft:entity.villager.no hostile @a ~ ~ ~ 1 0.8
