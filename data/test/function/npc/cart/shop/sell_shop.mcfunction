#> test:npc/cart/shop/sell_shop
# 生成された売りの関数を呼ぶ
# @context 店のトロッコ
# @input
#   macro {shop}
#       店のid(NPC の定義から)
# @within
#   function test:npc/cart/populate_role
#   function test:npc/cart/shop/sell_run

$function test:shop/generated/sell/$(shop)
