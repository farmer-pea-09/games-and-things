data modify storage lookout:name got set value ""
data modify storage lookout:name got set from entity @s CustomName.text
execute store success score #diff lookout.var run data modify storage lookout:name got set from storage lookout:name from
execute if score #diff lookout.var matches 0 run data modify entity @s CustomName.text set from storage lookout:name to
execute if score #diff lookout.var matches 0 run data modify entity @s CustomNameVisible set value 1b
execute if score #diff lookout.var matches 0 run scoreboard players add #renamed lookout.var 1
execute if score #diff lookout.var matches 0 run tellraw @a[tag=lookout.namer,limit=1] [{"text":"Now named ","color":"gold"},{"selector":"@s","color":"yellow"},{"text":".","color":"gold"}]
