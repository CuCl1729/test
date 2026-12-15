#> test:craft/custom/out/magic_seed
# loot.item に作る(個数は test:craft/custom/place_out が入れる)
# @input
#   macro {id}
#       魔法作物のid
# @within
#   function test:craft/custom/build_result
#   function test:item/refresh/k/id
#   function test:item/refresh/k/plain
#   function test:npc/cart/shop/buy_do
#   function test:npc/cart/shop/display

$function test:item/magic_seed/build {id:"$(id)"}
