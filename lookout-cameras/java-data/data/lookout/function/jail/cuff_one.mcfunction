scoreboard players add #next lookout.cuff 1
scoreboard players operation @s lookout.cuff = #next lookout.cuff
scoreboard players operation @a[tag=lookout.officer,limit=1] lookout.cuff = #next lookout.cuff
tag @s add lookout.arrested
data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b}
scoreboard players set #cuffed lookout.var 1
playsound minecraft:block.chain.place neutral @a[tag=lookout.officer] ~ ~ ~ 0.8 0.7
tellraw @a[tag=lookout.officer] [{"selector":"@s","color":"yellow"},{"text":" is under arrest. They will walk behind you to the cell.","color":"gold"}]
