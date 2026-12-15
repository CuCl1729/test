#> test:item/refresh/ender
# エンダーチェストの中身を storage test: item_ref.q に足す
# @context プレイヤー
# @within function test:item/refresh/scan

data modify storage test: item_ref.list set from entity @s EnderItems
data modify storage test: item_ref.pre set value "enderchest."
function test:item/refresh/list_loop
