#> test:item/refresh/cursor
# カーソルのアイテムをシュルカーボックスの1つ目に写して読み、直す
# @context プレイヤー(オーバーワールドの 0 0 0 で)
# @within function test:item/refresh/scan

item replace block 0 -64 0 container.0 from entity @s player.cursor
data modify storage test: item_ref.e set value {slot:"player.cursor"}
data modify storage test: item_ref.e.item set from block 0 -64 0 Items[{Slot:0b}]
function test:item/refresh/one
