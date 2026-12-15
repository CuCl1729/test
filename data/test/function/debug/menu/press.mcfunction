#> test:debug/menu/press
# デバッグメニューのボタン(/trigger test.ui.dialog.debug)を押した人の分の、控えたコマンドを実行する
# 正の値は Dialog のボタンで「欄の値×10000+番号」(番号はその人が最後に開いた Dialog の順番)。負の値はチャットのボタン(test:debug/menu/link の番号)
# @context /trigger test.ui.dialog.debug を押した、デバッグメニューを開いたことのある人(test:tick から)
# @within function test:tick

scoreboard players operation #dbg_v test.temporary = @s test.ui.dialog.debug
scoreboard players set @s test.ui.dialog.debug 0
scoreboard players enable @s test.ui.dialog.debug
execute if score #dbg_v test.temporary matches ..-1 run return run function test:debug/menu/press_link

function #oh_my_dat:please
scoreboard players operation #dbg_n test.temporary = #dbg_v test.temporary
scoreboard players operation #dbg_n test.temporary %= #10000 test.constant
scoreboard players operation #dbg_v test.temporary /= #10000 test.constant
execute store result storage test: debug_work.press.x int 1 run scoreboard players get #dbg_v test.temporary
execute store result storage test: debug_work.press.i int 1 run scoreboard players remove #dbg_n test.temporary 1
return run function test:debug/menu/press_pick with storage test: debug_work.press
