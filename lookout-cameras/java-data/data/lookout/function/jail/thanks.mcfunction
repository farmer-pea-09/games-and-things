scoreboard players set #ctx lookout.var 11
function lookout:news/say
execute as @a[distance=..16] run scoreboard players set @s lookout.news 100
