#> test:npc/cart/populate_role
# @context トロッコ
# @input
#   macro {role, npc, pid, shop}
#       役割(shop / bank)ごとの画面を描く(test:npc/cart/<役割>/populate)
# @within
#   function test:npc/cart/populate
#   function test:npc/cart/populate_role

$function test:npc/cart/$(role)/populate {npc:"$(npc)",pid:$(pid),shop:"$(shop)"}
