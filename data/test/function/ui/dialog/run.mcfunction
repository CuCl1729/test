#> test:ui/dialog/run
# 控えたコマンドを1つ実行する
# @context /trigger test.ui.dialog を押したプレイヤー
# @input
#   macro {cmd}
#       コマンド(先頭の / なし)
# @within function test:ui/dialog/press_pick

$return run $(cmd)
