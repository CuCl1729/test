#> test:craft/custom/out/consumable
# デバッグで配るものと重なるよう、test:loot/give と同じ tooltip_display を足す。loot.item に作る(個数は test:craft/custom/place_out が入れる)
# @input
#   macro {id}
#       消耗品のid
# @within
#   function test:craft/custom/build_result
#   function test:item/refresh/k/id
#   function test:item/refresh/k/plain
#   function test:npc/cart/shop/buy_do
#   function test:npc/cart/shop/display
#   function test:talk/generated/act/a6

$function test:item/consumable/build {id:"$(id)"}
function test:craft/custom/out/loot_style
