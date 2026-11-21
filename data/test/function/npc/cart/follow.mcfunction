#> test:npc/cart/follow
# 自分のトロッコを頭の位置に動かす(開いている間は視点が動かないので、そのまま付いてくる)
# @context プレイヤー
# @within
#   function test:npc/cart/lost
#   function test:npc/cart/player
#   function test:npc/cart/populate_role

execute anchored eyes positioned ^ ^-0.35 ^ run tp @e[type=chest_minecart,tag=npc_cart_mine] ~ ~ ~
