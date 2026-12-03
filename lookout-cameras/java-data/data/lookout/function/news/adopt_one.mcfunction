tag @s remove lookout.ward
tag @s add lookout.child
scoreboard players operation @s lookout.kid = #next lookout.kid
scoreboard players set @s lookout.grow 3600
data merge entity @s {NoAI:0b,Invulnerable:1b,PersistenceRequired:1b,CustomNameVisible:1b,Age:-999999,IsBaby:1b,CustomName:{text:"Child",color:"aqua"}}
tp @s @a[tag=lookout.papa,limit=1]
