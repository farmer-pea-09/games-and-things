scoreboard objectives add woodlend.use minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add woodlend.rod minecraft.used:minecraft.fishing_rod
scoreboard objectives add woodlend.ball minecraft.used:minecraft.snowball
scoreboard objectives add woodlend.horn minecraft.used:minecraft.goat_horn
scoreboard objectives add woodlend.bottle minecraft.used:minecraft.experience_bottle
scoreboard objectives add woodlend.wind minecraft.used:minecraft.wind_charge
scoreboard objectives add woodlend.id dummy
scoreboard objectives add woodlend.var dummy
scoreboard objectives add woodlend.hurt dummy
scoreboard objectives add woodlend.cool dummy
scoreboard objectives add woodlend.kitted dummy
execute unless score #loaded woodlend.var matches 1 run tellraw @a [{"text":"Woodlend Walker is on. ","color":"dark_green"},{"text":"/function woodlend:kit","color":"gold"}]
scoreboard players set #loaded woodlend.var 1
