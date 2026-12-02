scoreboard players operation #cid lookout.var = @s lookout.id
tag @s add lookout.this
execute as @a[distance=..5,gamemode=!spectator] run function lookout:motion/note
tag @s remove lookout.this
