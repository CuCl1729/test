#> test:big/from_int
# 32bitの整数 #big_x test.temporary を大きな数にして #a に入れる
# @within
#   function test:buff/resource/mitigate_unit
#   function test:damage/atk_pct
#   function test:damage/pre_el
#   function test:damage/pre_magic_atk
#   function test:damage/stat_term
#   function test:enchant/extra_one
scoreboard players operation #a test.big.hi = #big_x test.temporary
scoreboard players operation #a test.big.hi /= #10000 test.constant
scoreboard players operation #a test.big.lo = #big_x test.temporary
scoreboard players operation #a test.big.lo %= #10000 test.constant
