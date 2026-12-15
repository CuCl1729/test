#> test:item/refresh/list_one
# item_ref.list[0] を storage test: item_ref.e = {slot, item} にして直す
# @context プレイヤー(オーバーワールドの 0 0 0 で)
# @within function test:item/refresh/list_loop

data modify storage test: item_ref.a set value {pre:"",n:0}
data modify storage test: item_ref.a.pre set from storage test: item_ref.pre
execute store result storage test: item_ref.a.n int 1 run data get storage test: item_ref.list[0].Slot
function test:item/refresh/list_slot with storage test: item_ref.a
data modify storage test: item_ref.e.item set from storage test: item_ref.list[0]
function test:item/refresh/one
