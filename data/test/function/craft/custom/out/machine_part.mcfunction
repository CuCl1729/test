#> test:craft/custom/out/machine_part
# loot.item に作る(個数は test:craft/custom/place_out が入れる)
# @input
#   macro {id}
#       機械の部品のid(casing_<筐体> / port_in / port_out)
# @within
#   function test:craft/custom/build_result
#   function test:item/refresh/k/id
#   function test:item/refresh/k/plain
#   function test:npc/cart/shop/buy_do
#   function test:npc/cart/shop/display

$function test:item/machine/build {id:"$(id)"}
