#> test:factory/go_tp
# そこへ移す
# @context プレイヤー
# @input
#   macro {cx, cz, wall}
#       区画の真ん中と、床の1つ上の高さ(ほかのキーも渡ってくるが使わない)
# @within
#   function test:debug/factory_goto
#   function test:factory/go_try

$execute in test:factory run tp @s $(cx) $(wall) $(cz)
