#> test:debug/menu/casing_button
# 名前を引いて、ボタンの1行を出す
# @context メニューを開いたプレイヤー
# @input
#   macro {id}
#       筐体の種類
# @within function test:debug/menu/casing_loop

$data modify storage test: debug_work.casing_arg.name set from storage test: asset.casing.$(id).name
function test:debug/menu/casing_button_add with storage test: debug_work.casing_arg
