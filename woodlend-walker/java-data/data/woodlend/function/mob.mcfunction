effect give @s minecraft:invisibility 15 0 true
execute if data entity @s Owner run data remove entity @s Owner
execute if data entity @s Sitting run data modify entity @s Sitting set value 0b
execute store result score @s woodlend.hurt run data get entity @s HurtTime
execute if entity @s[tag=woodlend.calm] if score @s woodlend.hurt matches 1.. run function woodlend:enrage
execute if entity @s[tag=woodlend.eating] run function woodlend:chase
execute if entity @s[tag=!woodlend.calm,tag=!woodlend.eating] if entity @a[distance=..16,gamemode=!spectator] run function woodlend:aggro
