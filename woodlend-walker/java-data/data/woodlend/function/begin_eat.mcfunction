tag @s add woodlend.eating
summon minecraft:marker ~ ~ ~ {Tags:["woodlend.food","woodlend.new"]}
summon minecraft:pig ~ ~ ~ {Tags:["woodlend.bait","woodlend.new"],Silent:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b}],attributes:[{id:"minecraft:scale",base:0.1}]}
scoreboard players operation @e[tag=woodlend.new] woodlend.id = @s woodlend.id
data modify entity @s AngryAt set from entity @e[type=minecraft:pig,tag=woodlend.new,limit=1] UUID
data modify entity @s AngerTime set value 1000000
tag @e[tag=woodlend.new] remove woodlend.new
playsound minecraft:entity.wolf.ambient hostile @a ~ ~ ~ 0.8 1.2
