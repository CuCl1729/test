#> test:debug/menu/press_link
# チャットのボタン(test:debug/menu/link)の、控えたコマンドを実行する
# @context /trigger test.ui.dialog.debug を押した、デバッグメニューを開いたことのある人
# @within function test:debug/menu/press

execute store result storage test: debug_work.press.id int -1 run scoreboard players get #dbg_v test.temporary
return run function test:debug/menu/press_link_pick with storage test: debug_work.press
