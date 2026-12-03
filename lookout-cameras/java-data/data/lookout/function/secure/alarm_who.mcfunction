data modify storage lookout:sec a set from entity @s UUID
execute store success score #diff lookout.var run data modify storage lookout:sec a set from storage lookout:sec who
execute if score #diff lookout.var matches 0 run title @s actionbar {"text":"A beam was tripped.","color":"red"}
