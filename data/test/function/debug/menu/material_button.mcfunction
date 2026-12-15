#> test:debug/menu/material_button
# 素材の Dialog に、その素材を個数の欄の数だけ出すボタンを足す。ボタンの文字は素材の名前
# @context メニューを開いたプレイヤー
# @input
#   macro {id}
#       素材のid
# @within function test:debug/menu/material_loop

# $(count) は押したときに個数の欄で埋まるので、マクロでない行で置く
data modify storage test: debug_work.ib set value {fn:"test:item/material/give",input:"count",ph:"$(count)",args:{}}
$data modify storage test: debug_work.ib.args.id set value "$(id)"
$data modify storage test: debug_work.ib.label set from storage test: asset.material.$(id).name
function test:debug/menu/btn_in
