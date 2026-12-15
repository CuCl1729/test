#> test:debug/menu/press_link_pick
# 控えた番号のコマンドを実行する(古くて消えた番号なら何もしない)
# @context /trigger test.ui.dialog.debug を押した、デバッグメニューを開いたことのある人
# @input
#   macro {id}
#       控えた番号
# @within function test:debug/menu/press_link

data remove storage test: debug_work.press.e
$data modify storage test: debug_work.press.e set from storage test: debug.links[{id:$(id)}]
execute unless data storage test: debug_work.press.e run return fail
return run function test:debug/menu/run with storage test: debug_work.press.e
