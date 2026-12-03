execute store result score #fall lookout.var run data get entity @s FallDistance 10
execute if score #fall lookout.var matches ..5 run tag @s remove lookout.fell
