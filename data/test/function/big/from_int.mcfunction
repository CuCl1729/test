#> test:big/from_int
# 32bitの整数 #big_x test.temporary を大きな数にして #a に入れる
# @public
scoreboard players operation #a test.big.hi = #big_x test.temporary
scoreboard players operation #a test.big.hi /= #10000 test.constant
scoreboard players operation #a test.big.lo = #big_x test.temporary
scoreboard players operation #a test.big.lo %= #10000 test.constant
