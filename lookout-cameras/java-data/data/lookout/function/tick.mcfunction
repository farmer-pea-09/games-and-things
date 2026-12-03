execute as @a[tag=!lookout.ready] run function lookout:welcome
execute as @a[scores={lookout.use_cam=1..}] at @s run function lookout:use_cam
execute as @a[scores={lookout.use_tab=1..}] at @s run function lookout:use_tab
execute as @a[scores={lookout.menu=1..}] run function lookout:menu/dispatch
execute as @e[type=minecraft:interaction,tag=lookout.hit] if data entity @s attack run function lookout:remove/from_hit
execute as @a[scores={lookout.watching=1..}] run function lookout:watch/tick
scoreboard players add #motion lookout.var 1
execute if score #motion lookout.var matches 40.. run function lookout:motion/scan
execute as @a[tag=!lookout.cams2] run function lookout:unlock
function lookout:secure/tick
function lookout:news/tick
function lookout:stream/tick
scoreboard players enable @a lookout.menu
