#> test:debug/menu/show_now
# 組み立てた Dialog を開く
# @context メニューを開いたプレイヤー
# @input
#   macro {dlg}
#       Dialog の中身
# @within function test:debug/menu/show

$return run dialog show @s $(dlg)
