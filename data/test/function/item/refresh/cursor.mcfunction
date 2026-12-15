#> test:item/refresh/cursor
# カーソルのアイテム(シュルカーボックスの1つ目に写してある)を直す
# @context プレイヤー(オーバーワールドの 0 0 0 で)
# @within function test:item/refresh/scan

data modify storage test: item_ref.e set value {slot:"player.cursor"}
data modify storage test: item_ref.e.item set from block 0 -64 0 Items[{Slot:0b}]
function test:item/refresh/one
