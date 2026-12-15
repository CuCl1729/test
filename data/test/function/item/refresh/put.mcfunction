#> test:item/refresh/put
# シュルカーボックスの1つ目のアイテムを、プレイヤーの欄 slot に置く
# @context プレイヤー(オーバーワールドで)
# @input
#   macro {slot}
#       item replace の欄の名前
# @within function test:item/refresh/one

$item replace entity @s $(slot) from block 0 -64 0 container.0
