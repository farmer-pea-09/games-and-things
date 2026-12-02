execute if score @s lookout.cyaw matches 1800.. run scoreboard players remove @s lookout.cyaw 3600
execute if score @s lookout.cyaw matches 1800.. run function lookout:watch/pose_wrap
execute if score @s lookout.cyaw matches ..-1801 run scoreboard players add @s lookout.cyaw 3600
execute if score @s lookout.cyaw matches ..-1801 run function lookout:watch/pose_wrap
execute if score @s lookout.cpitch matches 901.. run scoreboard players set @s lookout.cpitch 900
execute if score @s lookout.cpitch matches ..-901 run scoreboard players set @s lookout.cpitch -900
