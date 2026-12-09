scoreboard players remove @s lookout.term 1
execute if score @s lookout.term matches 600 run tellraw @a[distance=..20] {"text":"The bandit is halfway to becoming a villager.","color":"gray"}
execute if score @s lookout.term matches ..0 run function lookout:bank/reform
