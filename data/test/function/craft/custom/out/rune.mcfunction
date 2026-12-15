#> test:craft/custom/out/rune
# デバッグで配るもの(test:loot/give を通る)と重なるよう、同じ tooltip_display を足す。loot.item に作る(個数は test:craft/custom/place_out が入れる)
# @input
#   macro {id}
#       ルーンのid
# @within
#   function test:craft/custom/build_result
#   function test:item/refresh/k/id
#   function test:item/refresh/k/plain
#   function test:npc/cart/shop/buy_do
#   function test:npc/cart/shop/display

$function test:item/rune/build {id:"$(id)"}
function test:craft/custom/out/loot_style
