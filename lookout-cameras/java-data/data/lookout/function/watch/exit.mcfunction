execute if score @s lookout.watching matches ..0 run tellraw @s {"text":"You are not watching a camera.","color":"gray"}
execute if score @s lookout.watching matches 1.. run function lookout:watch/stop
