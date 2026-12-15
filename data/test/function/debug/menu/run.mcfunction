#> test:debug/menu/run
# 控えたコマンドを1つ実行する
# @context /trigger test.ui.dialog.debug を押したプレイヤー
# @input
#   macro {cmd}
#       コマンド(先頭の / なし)
# @within
#   function test:debug/menu/press_link_pick
#   function test:debug/menu/press_pick

$return run $(cmd)
