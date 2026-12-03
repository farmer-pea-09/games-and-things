execute if score #kind lookout.var matches 6.. run function lookout:props/summon
function lookout:stream/bind
execute if entity @s[gamemode=!creative] run function lookout:place/consume
execute if score #kind lookout.var matches 6.. run tellraw @s {"text":"Prop placed. Sneak and right-click to pick it up.","color":"green"}
playsound minecraft:block.metal.place block @a ~ ~ ~ 0.7 1.3
