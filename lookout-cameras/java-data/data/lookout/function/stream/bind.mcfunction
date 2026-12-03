scoreboard players add #next lookout.id 1
scoreboard players operation @e[tag=lookout.newride] lookout.id = #next lookout.id
tag @e[tag=lookout.newride] remove lookout.newride
