data remove entity @s attack
scoreboard players operation #id lookout.id = @s lookout.id
execute at @s as @p[distance=..8] run function lookout:remove/by_id
