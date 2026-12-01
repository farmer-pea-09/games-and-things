scoreboard players set #found lookout.var 1
execute store result score #pub lookout.var run data get storage lookout:tmp cur.public
execute if score #pub lookout.var matches 1 run data modify storage lookout:tmp cur.public set value 0b
execute if score #pub lookout.var matches 0 run data modify storage lookout:tmp cur.public set value 1b
data modify storage lookout:data cameras append from storage lookout:tmp cur
