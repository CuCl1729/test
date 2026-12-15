#> test:craft/custom/out/gather_tool
# loot.item に作る(個数は test:craft/custom/place_out が入れる)
# @input
#   macro {id}
#       採取の道具のid
# @within
#   function test:craft/custom/build_result
#   function test:item/refresh/k/id
#   function test:item/refresh/k/plain
#   function test:npc/cart/shop/buy_do
#   function test:npc/cart/shop/display

$function test:item/gather_tool/build {id:"$(id)"}
