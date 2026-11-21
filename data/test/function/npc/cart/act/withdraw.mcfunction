#> test:npc/cart/act/withdraw
# 口座の残高が足りれば引いてコインで渡し、足りなければ何もせずに「足りない」と出す
# @context 引き出すボタンを取ったプレイヤー
# @input
#   macro {n}
#       金額
# @within
#   function test:npc/cart/act/withdraw_all
#   function test:npc/cart/click_act
#   function test:npc/cart/populate_role

scoreboard players add @s test.money 0
$execute unless score @s test.money matches $(n).. run return run tellraw @s {text:"残高が足りない",color:"red"}
$scoreboard players remove @s test.money $(n)
$scoreboard players set #md test.temporary -$(n)
function test:money/show
$function test:money/give_coins {n:$(n)}
