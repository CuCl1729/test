#> test:npc/cart/repop
# そのトロッコを描き直す(取られた見本やボタンを元のスロットに戻す)
# @input
#   macro {cart, npc}
#       押されたトロッコの持ち主の番号と NPC id
# @within
#   function test:npc/cart/click
#   function test:npc/cart/populate_role

$execute as @e[type=chest_minecart,tag=npc_cart] if score @s test.npc.cart_owner matches $(cart) at @s run function test:npc/cart/populate {npc:"$(npc)"}
