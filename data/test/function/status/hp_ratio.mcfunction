#> test:status/hp_ratio
# 今のHP ÷ 最大HP を #hp_digits test.temporary 桁(1 なら10倍、2 なら100倍)の整数にして #hp_ratio test.temporary に入れる
# (小さい方へ切り捨て)。最大HPが0以下なら #hp_ratio は触らない(呼ぶ側が既定値を入れておく)。
# 読んだ値は #hp_c / #hp_m(test.big.hi / .lo)に残す(HPバーが使う)
# 割り方は test:status/ratio
# @context HPを持つ相手
# @within
#   function test:battle/enemy_ai/decide
#   function test:boss/bar_set
#   function test:consumable/heal
#   function test:status/hp_display_tick
execute store result score #hp_c test.big.hi run scoreboard players get @s test.status.hp.hi
execute store result score #hp_c test.big.lo run scoreboard players get @s test.status.hp.lo
execute store result score #hp_m test.big.hi run scoreboard players get @s test.status.hp_max.hi
execute store result score #hp_m test.big.lo run scoreboard players get @s test.status.hp_max.lo
return run function test:status/ratio
