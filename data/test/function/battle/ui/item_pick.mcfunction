#> test:battle/ui/item_pick
# そのアイテムを使う
# (チャット式の test:battle/ui/item_resolve と、トロッコ式の test:battle/ui/item_cart_tick から呼ぶ)
# @context アイテムを選んだプレイヤー
# @input
#   macro {index}
#       data.turn.item_slot の位置
# @within
#   function test:battle/ui/cart_answer
#   function test:battle/ui/item_resolve

$execute unless data entity @n[tag=battle_marker,distance=..64] data.turn.item_slot[$(index)] run return 0
$data modify storage test: registry_work.item_use set from entity @n[tag=battle_marker,distance=..64] data.turn.item_slot[$(index)]
function test:battle/action/item_use with storage test: registry_work.item_use
