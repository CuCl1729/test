#> test:big/min
# #a を下限(hi -2147483647、lo 0)にする。上限と符号を入れ替えても収まるよう、hi の -2147483648 は使わない
# @within
#   function test:big/add
#   function test:big/mul_over
#   function test:big/mul_pct
#   function test:big/sub
scoreboard players set #a test.big.hi -2147483647
scoreboard players set #a test.big.lo 0
