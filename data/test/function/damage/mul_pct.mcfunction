#> test:damage/mul_pct
# #mp_x test.temporary に #mp_p test.temporary (%) を掛ける(x × p ÷ 100、切り捨て)。p は 0 以上。
# そのまま掛けると 2^31 を超えて値が回るので、x = 100q + r に分けて q×p + r×p÷100 で計算する(結果は同じ)。
# 本当の答えが 2^31−1 を超えるときは 2^31−1 にする
# @within
#   function test:buff/resource/mitigate_unit
#   function test:damage/type_scale
#   function test:enchant/bake_mp
#   function test:enchant/bake_mp_rate
#   function test:enchant/weapon_damage_one
scoreboard players operation #mp_q test.temporary = #mp_x test.temporary
scoreboard players operation #mp_q test.temporary /= #100 test.constant
scoreboard players operation #mp_x test.temporary %= #100 test.constant
scoreboard players operation #mp_x test.temporary *= #mp_p test.temporary
scoreboard players operation #mp_x test.temporary /= #100 test.constant

scoreboard players set #mp_lim test.temporary 2147483647
execute if score #mp_p test.temporary matches 1.. run scoreboard players operation #mp_lim test.temporary /= #mp_p test.temporary
execute if score #mp_p test.temporary matches 1.. if score #mp_q test.temporary > #mp_lim test.temporary run return run scoreboard players set #mp_x test.temporary 2147483647

scoreboard players operation #mp_q test.temporary *= #mp_p test.temporary
scoreboard players operation #mp_x test.temporary += #mp_q test.temporary
# q×p が上限ぎりぎりのとき、端数を足して回ることがある(どちらも 0 以上なので、回ると負になる)
execute if score #mp_q test.temporary matches 0.. if score #mp_x test.temporary matches ..-1 run scoreboard players set #mp_x test.temporary 2147483647
