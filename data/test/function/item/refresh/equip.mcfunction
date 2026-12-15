#> test:item/refresh/equip
# 防具の欄・オフハンドのアイテムを直す
# @context プレイヤー(オーバーワールドの 0 0 0 で)
# @input
#   macro {key, slot}
#       プレイヤーのデータの equipment のキーと、item replace の欄の名前
# @within function test:item/refresh/scan

$data modify storage test: item_ref.e set value {slot:"$(slot)"}
$data modify storage test: item_ref.e.item set from entity @s equipment.$(key)
function test:item/refresh/one
