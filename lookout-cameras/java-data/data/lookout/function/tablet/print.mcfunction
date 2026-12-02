execute store result score #id lookout.var run data get storage lookout:tmp cur.id
scoreboard players set #watch lookout.var 1000000
scoreboard players operation #watch lookout.var += #id lookout.var
scoreboard players set #del lookout.var 2000000
scoreboard players operation #del lookout.var += #id lookout.var
scoreboard players set #tog lookout.var 3000000
scoreboard players operation #tog lookout.var += #id lookout.var
scoreboard players set #pal lookout.var 4000000
scoreboard players operation #pal lookout.var += #id lookout.var
execute store result storage lookout:tmp watch int 1 run scoreboard players get #watch lookout.var
execute store result storage lookout:tmp del int 1 run scoreboard players get #del lookout.var
execute store result storage lookout:tmp tog int 1 run scoreboard players get #tog lookout.var
execute store result storage lookout:tmp pal int 1 run scoreboard players get #pal lookout.var
data modify storage lookout:tmp name set from storage lookout:tmp cur.name
data modify storage lookout:tmp type set from storage lookout:tmp cur.type
execute if score #owner lookout.var matches 1 run function lookout:tablet/print_owner with storage lookout:tmp
execute if score #owner lookout.var matches 0 run function lookout:tablet/print_view with storage lookout:tmp
scoreboard players add #printed lookout.var 1
