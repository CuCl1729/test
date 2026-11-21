#> test:npc/cart/act/page_prev
# 前の14個を出す(描き直しは呼び出し元)
# @context [前のページ] を取ったプレイヤー
# @input
#   macro {cart}
#       トロッコの持ち主の番号
# @within
#   function test:npc/cart/click_act
#   function test:npc/cart/populate_role

$execute as @e[type=chest_minecart,tag=npc_cart] if score @s test.npc.cart_owner matches $(cart) run scoreboard players remove @s test.npc.cart_page 1
