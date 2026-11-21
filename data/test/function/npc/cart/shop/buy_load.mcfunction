#> test:npc/cart/shop/buy_load
# その品物の定義で買う
# @context 買う人
# @input
#   macro {shop, i}
#       店と品物の番号
# @within
#   function test:npc/cart/act/buy
#   function test:npc/cart/populate_role

$data modify storage test: cart_work.e set from storage test: asset.shop.$(shop).items[$(i)]
function test:npc/cart/shop/buy_do with storage test: cart_work.e
