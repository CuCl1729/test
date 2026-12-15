#> test:debug/menu/press_in
# 欄を使うボタンの args に、欄の値を入れる
# @context /trigger test.ui.dialog.debug を押したプレイヤー
# @input
#   macro {input}
#       欄の名前(args での名前)
# @within function test:debug/menu/press_pick

$data modify storage test: debug_work.press.e.args.$(input) set from storage test: debug_work.press.x
