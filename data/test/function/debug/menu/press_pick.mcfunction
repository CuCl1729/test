#> test:debug/menu/press_pick
# 控えたコマンドの i 番目(0から)を実行する。欄を使うボタンなら、欄の値を args に足して関数を呼ぶ
# @context /trigger test.ui.dialog.debug を押したプレイヤー
# @input
#   macro {i, x}
#       控えたコマンドの位置 / 欄の値
# @within function test:debug/menu/press

data remove storage test: debug_work.press.e
$data modify storage test: debug_work.press.e set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.debug_ui[$(i)]
execute unless data storage test: debug_work.press.e run return fail
execute if data storage test: debug_work.press.e.cmd run return run function test:debug/menu/run with storage test: debug_work.press.e
function test:debug/menu/press_in with storage test: debug_work.press.e
return run function test:debug/menu/run_fn with storage test: debug_work.press.e
