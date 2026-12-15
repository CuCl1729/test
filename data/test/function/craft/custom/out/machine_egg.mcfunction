#> test:craft/custom/out/machine_egg
# test:machine/give_egg と同じもの(loot/give の tooltip_display も足す)。loot.item に作る(個数は test:craft/custom/place_out が入れる)
# @input
#   macro {id}
#       機械のid
# @within
#   function test:craft/custom/build_result
#   function test:item/refresh/k/egg
#   function test:item/refresh/k/id
#   function test:item/refresh/k/plain
#   function test:npc/cart/shop/buy_do
#   function test:npc/cart/shop/display

$function test:machine/build_egg {id:"$(id)"}
function test:craft/custom/out/loot_style
