execute store result score #dir lookout.var run random value 0..3
execute if score #dir lookout.var matches 0 at @s rotated 0 0 run function lookout:tame/wander_step
execute if score #dir lookout.var matches 1 at @s rotated 90 0 run function lookout:tame/wander_step
execute if score #dir lookout.var matches 2 at @s rotated 180 0 run function lookout:tame/wander_step
execute if score #dir lookout.var matches 3 at @s rotated 270 0 run function lookout:tame/wander_step
