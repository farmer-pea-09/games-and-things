scoreboard players set #found lookout.var 1
scoreboard players set #opened lookout.var 0
execute positioned ~-2 ~-1 ~-2 run function lookout:secure/plane
execute positioned ~-2 ~ ~-2 run function lookout:secure/plane
execute positioned ~-2 ~1 ~-2 run function lookout:secure/plane
execute if score #opened lookout.var matches 1.. run playsound minecraft:block.iron_door.open block @a[tag=lookout.passer] ~ ~ ~ 0.8 1.1
execute if score #opened lookout.var matches 1.. run tellraw @a[tag=lookout.passer] {"text":"Lock opened. The door stays open for a moment.","color":"green"}
execute if score #opened lookout.var matches 0 unless entity @e[type=minecraft:marker,tag=lookout.held,distance=..4,limit=1] run tellraw @a[tag=lookout.passer] {"text":"No door is next to this lock. Put the lock beside an iron door.","color":"red"}
