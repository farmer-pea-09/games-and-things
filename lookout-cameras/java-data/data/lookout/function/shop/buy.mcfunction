scoreboard players set @s lookout.cool 20
function lookout:shop/hours
execute unless score #open lookout.var matches 1 run function lookout:shop/closed
execute unless score #open lookout.var matches 1 run return 0
scoreboard players operation #kind lookout.var = @s lookout.type
execute as @p[distance=..5,gamemode=!spectator] at @s run function lookout:shop/pay
