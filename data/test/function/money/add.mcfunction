#> test:money/add
# 足したら残高をアクションバーに出す
# @context プレイヤー
# @input
#   macro {n}
#       口座に足す金額(0以上)
# @within
#   function test:debug/money_add
#   function test:npc/cart/act/deposit_all
#   function test:npc/cart/act/sell
#   function test:npc/cart/bank/deposited

scoreboard players add @s test.money 0
$scoreboard players add @s test.money $(n)
$scoreboard players set #md test.temporary $(n)
function test:money/show
