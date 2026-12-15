#> test:ui/dialog/press_pick
# 控えたコマンドの i 番目(0から)を実行する
# @context /trigger test.ui.dialog を押したプレイヤー
# @input
#   macro {i}
#       控えたコマンドの位置
# @within function test:ui/dialog/press

data remove storage test: ui_work.press.e
$data modify storage test: ui_work.press.e set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.ui[$(i)]
execute unless data storage test: ui_work.press.e run return fail
return run function test:ui/dialog/run with storage test: ui_work.press.e
