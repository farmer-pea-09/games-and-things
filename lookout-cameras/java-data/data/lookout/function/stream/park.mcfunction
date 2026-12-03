execute if entity @s[tag=lookout.pot] as @a[tag=lookout.rider,limit=1] run function lookout:give/pot
execute if entity @s[tag=lookout.potion] as @a[tag=lookout.rider,limit=1] run function lookout:give/potion
execute if entity @s[tag=lookout.trophy] as @a[tag=lookout.rider,limit=1] run function lookout:give/trophy
execute if entity @s[tag=lookout.stand] as @a[tag=lookout.rider,limit=1] run function lookout:give/stand
execute if entity @s[tag=lookout.snack] as @a[tag=lookout.rider,limit=1] run function lookout:give/snack
execute if entity @s[tag=lookout.frame] as @a[tag=lookout.rider,limit=1] run function lookout:give/frame
execute if entity @s[tag=lookout.candle] as @a[tag=lookout.rider,limit=1] run function lookout:give/candle
execute if entity @s[tag=lookout.cushion] as @a[tag=lookout.rider,limit=1] run function lookout:give/cushion
kill @e[tag=lookout.thisride]
kill @e[tag=lookout.thisshow]
kill @s
tellraw @a[tag=lookout.rider,limit=1] {"text":"Picked up.","color":"gray"}
