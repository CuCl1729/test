#> test:debug/menu/run_fn
# 欄を使うボタンの関数を、args を引数にして呼ぶ
# @context /trigger test.ui.dialog.debug を押したプレイヤー
# @input
#   macro {fn}
#       関数のid
# @within function test:debug/menu/press_pick

$return run function $(fn) with storage test: debug_work.press.e.args
