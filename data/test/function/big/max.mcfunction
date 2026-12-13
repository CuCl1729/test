#> test:big/max
# #a を上限(hi 2147483647、lo 9999。表示で約2147億)にする
# @within
#   function test:big/add
#   function test:big/mul_over
#   function test:big/sub
scoreboard players set #a test.big.hi 2147483647
scoreboard players set #a test.big.lo 9999
