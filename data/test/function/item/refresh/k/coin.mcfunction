#> test:item/refresh/k/coin
# 硬貨を custom_data.test.coin(額面)から作り直す
# @within function test:item/refresh/kind

data modify storage test: item_ref.a set value {}
data modify storage test: item_ref.a.value set from storage test: item_ref.d.test.coin
function test:item/coin/build with storage test: item_ref.a
return run execute if data storage test: loot.item.id
