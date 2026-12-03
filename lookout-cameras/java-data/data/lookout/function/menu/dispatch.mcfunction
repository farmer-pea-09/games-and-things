scoreboard players operation @s lookout.sel = @s lookout.menu
scoreboard players set @s lookout.menu 0
execute if score @s lookout.sel matches 1 run function lookout:tablet/mode_public
execute if score @s lookout.sel matches 2 run function lookout:tablet/mode_mine
execute if score @s lookout.sel matches 3 run function lookout:tablet/next_page
execute if score @s lookout.sel matches 4 run function lookout:tablet/prev_page
execute if score @s lookout.sel matches 5 run function lookout:watch/cycle_next
execute if score @s lookout.sel matches 6 run function lookout:watch/cycle_prev
execute if score @s lookout.sel matches 7 run function lookout:watch/turn_left
execute if score @s lookout.sel matches 8 run function lookout:watch/turn_right
execute if score @s lookout.sel matches 9 run function lookout:watch/exit
execute if score @s lookout.sel matches 10 run function lookout:watch/pose_toggle
execute if score @s lookout.sel matches 11 run function lookout:motion/show
execute if score @s lookout.sel matches 12 run function lookout:grow/release
execute if score @s lookout.sel matches 1000000..1999999 run function lookout:watch/from_sel
execute if score @s lookout.sel matches 2000000..2999999 run function lookout:remove/from_sel
execute if score @s lookout.sel matches 3000000..3999999 run function lookout:menu/toggle_from_sel
execute if score @s lookout.sel matches 4000000..4999999 run function lookout:friend/from_sel
scoreboard players enable @s lookout.menu
