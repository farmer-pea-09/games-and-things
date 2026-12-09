scoreboard players set #nosed lookout.var 0
execute if items entity @p[distance=..5,gamemode=!spectator] weapon.mainhand minecraft:shears run tag @p[distance=..5,gamemode=!spectator] add lookout.snipper
execute if entity @p[distance=..5,tag=lookout.snipper] run function lookout:news/nose_snip
tag @a[tag=lookout.snipper,distance=..6] remove lookout.snipper
execute if score #nosed lookout.var matches 1 run return 0
execute as @p[distance=..5,gamemode=!spectator] run scoreboard players remove @s lookout.rep 1
execute as @p[distance=..5,gamemode=!spectator] run scoreboard players add @s lookout.hits 1
execute as @p[distance=..5,gamemode=!spectator] run scoreboard players set @s lookout.news 80
execute as @p[distance=..5,gamemode=!spectator] if score @s lookout.rep matches ..-8 run scoreboard players set @s lookout.rep -8
execute as @p[distance=..5,gamemode=!spectator] if score @s lookout.hits matches 3.. if score @s lookout.rep matches -2.. run scoreboard players set @s lookout.rep -3
execute store result score #pick lookout.var run time query gametime
scoreboard players set #pool lookout.var 4
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Ow! The town will remember that."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "That hurt. Word will travel."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Why would you hit me?"
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "The square saw that."
execute if score @p[distance=..5,gamemode=!spectator] lookout.hits matches 3 run data modify storage lookout:news msg set value "The town is wary of you."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
execute as @p[distance=..5,gamemode=!spectator] run function lookout:news/speak with storage lookout:news
