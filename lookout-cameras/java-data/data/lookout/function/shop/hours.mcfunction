execute store result score #sday lookout.var run time query day
scoreboard players set #week lookout.var 7
scoreboard players operation #sday lookout.var %= #week lookout.var
execute store result score #stime lookout.var run time query daytime
scoreboard players set #open lookout.var 0
scoreboard players set #rest lookout.var 0
execute if score #sday lookout.var matches 6 run scoreboard players set #rest lookout.var 1
execute if score #rest lookout.var matches 0 if score #stime lookout.var matches 0..4999 run scoreboard players set #open lookout.var 1
execute if score #rest lookout.var matches 0 if score #stime lookout.var matches 7000..11999 run scoreboard players set #open lookout.var 1
