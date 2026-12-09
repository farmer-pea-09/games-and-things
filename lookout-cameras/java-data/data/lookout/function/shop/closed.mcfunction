execute if score #rest lookout.var matches 1 run tellraw @p[distance=..6,gamemode=!spectator] {"text":"Shop Lane is closed. Today is the rest day.","color":"red"}
execute if score #rest lookout.var matches 0 if score #stime lookout.var matches 5000..6999 run tellraw @p[distance=..6,gamemode=!spectator] {"text":"The sellers are on a midday break.","color":"gold"}
execute if score #rest lookout.var matches 0 unless score #stime lookout.var matches 5000..6999 run tellraw @p[distance=..6,gamemode=!spectator] {"text":"Shop Lane is closed until sunrise.","color":"gold"}
playsound minecraft:entity.villager.no neutral @p[distance=..6,gamemode=!spectator]
