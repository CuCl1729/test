#> test:ui/dialog/show_now
# 組み立てた Dialog を開く
# @context Dialog を開くプレイヤー
# @input
#   macro {dlg}
#       Dialog の中身
# @within function test:ui/dialog/show

$return run dialog show @s $(dlg)
