#> test:craft/custom/out/factory_key
# 工場の鍵。loot.item に作る(個数は test:craft/custom/place_out が入れる)
# @input
#   macro {id}
#       (使わない)
# @within
#   function test:craft/custom/build_result
#   function test:item/refresh/k/id
#   function test:item/refresh/k/plain
#   function test:npc/cart/shop/buy_do
#   function test:npc/cart/shop/display

function test:item/factory_key/build
