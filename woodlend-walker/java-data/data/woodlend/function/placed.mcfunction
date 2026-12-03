scoreboard players set #step woodlend.var 40
scoreboard players set #claimed woodlend.var 0
scoreboard players set #food woodlend.var 0
execute anchored eyes positioned ^ ^ ^0.1 run function woodlend:ray
advancement revoke @s only woodlend:place_mushroom
