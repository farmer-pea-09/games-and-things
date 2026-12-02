scoreboard players remove @s lookout.sel 4000000
scoreboard players operation #id lookout.id = @s lookout.sel
tag @s add lookout.adder
scoreboard players set #found lookout.var 0
execute at @s as @a[tag=!lookout.adder,distance=..16,sort=nearest,limit=1] run function lookout:friend/pick
execute if score #found lookout.var matches 0 run tellraw @s {"text":"Stand within 16 blocks of the player you want to add.","color":"gray"}
execute if score #found lookout.var matches 1 run function lookout:friend/save
tag @s remove lookout.adder
execute if score #found lookout.var matches 1 run function lookout:tablet/show
