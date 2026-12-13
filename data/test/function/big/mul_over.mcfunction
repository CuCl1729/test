#> test:big/mul_over
# 内部。mul_pct が範囲を超えたとき、答えの符号の側の端で止める
# @within function test:big/mul_pct
execute if score #a test.big.hi matches 0.. if score #big_p test.temporary matches 0.. run return run function test:big/max
execute if score #a test.big.hi matches ..-1 if score #big_p test.temporary matches ..-1 run return run function test:big/max
function test:big/min
